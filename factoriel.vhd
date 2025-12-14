library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Entité definissant les ports pour le calcul de la factorielle
entity factoriel is
    Port (
        clk        : in  STD_LOGIC;             -- Horloge
        rst        : in  STD_LOGIC;             -- Réinitialisation
        start      : in  STD_LOGIC;             -- Démarrage du calcul
        n          : in  STD_LOGIC_VECTOR(7 downto 0); -- Valeur d'entrée n
        fact       : out STD_LOGIC_VECTOR(18 downto 0); -- Résultat n!
        done_flag  : out STD_LOGIC             -- Signal indiquant la fin du calcul
    );
end factoriel;

-- Architecture décrivant le comportement
architecture Behavioral of factoriel is

    -- Registres internes pour le calcul
    signal N_reg       : UNSIGNED(7 downto 0) := (others => '0'); -- Valeur n courante
    signal Fact_reg    : UNSIGNED(18 downto 0) := (others => '0'); -- Facteur courant
    signal Compteur     : UNSIGNED(7 downto 0) := (others => '0'); -- Compteur pour le produit
    signal Resultat  : UNSIGNED(18 downto 0) := (others => '0'); -- Résultat final

    -- Etats de la machine Ã  états
    type state_type is (IDLE, INITIAL, MULTIP, INCREM, CHECK, DONE);
    signal state       : state_type := IDLE;

begin

    -- Processus principal pour la machine Ã  etats
    process(clk, rst)
    begin
        if rst = '1' then
            -- Réinitialisation des signaux et retour Ã  l'état IDLE
            state       <= IDLE;
            N_reg       <= (others => '0');
            Fact_reg    <= (others => '0');
            Compteur     <= (others => '0');
            Resultat  <= (others => '0');
            done_flag   <= '0';
        elsif rising_edge(clk) then
            case state is
                when IDLE =>
                    if start = '1' then
                        -- Initialisation des registres pour commencer le calcul
                        N_reg       <= UNSIGNED(n);
                        Fact_reg    <= to_unsigned(1, 19); -- Initialiser fact a  1
                        Compteur     <= to_unsigned(1, 8); -- Initialiser compteur a  1
                        done_flag   <= '0';
                        state       <= INITIAL;
                    end if;

                when INITIAL =>
                    -- Passer directement a  l'étape de multiplication
                    state <= MULTIP;

                when MULTIP =>
                    -- Multiplication intermediaire
                    Fact_reg <= resize(Fact_reg * Compteur, 19);
                    state    <= INCREM;

                when INCREM =>
                    -- Incrementer le compteur
                    Compteur <= Compteur + 1;
                    state   <= CHECK;

                when CHECK =>
                    -- Vérifier si le compteur a atteint la valeur n
                    if Compteur > N_reg then
                        Resultat <= Fact_reg; -- Stocker le resultat final
                        state      <= DONE;
                    else
                        state      <= MULTIP;
                    end if;

                when DONE =>
                    -- Indiquer la fin du calcul
                    done_flag <= '1';
                    state     <= IDLE;

                when others =>
                    -- Par defaut, retour Ã  l'etat IDLE
                    state <= IDLE;
            end case;
        end if;
    end process;

    -- Mise Ã  jour de la sortie avec le resultat final
    fact <= STD_LOGIC_VECTOR(Resultat);

end Behavioral;
