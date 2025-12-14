library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Entite du testbench
entity tb_factoriel is
end tb_factoriel;

-- Architecture comportementale du testbench
architecture Behavioral of tb_factoriel is
    -- Declaration des signaux pour connecter le testbench à l'entite factorielle
    signal clk       : STD_LOGIC := '0';               -- Signal d'horloge
    signal rst       : STD_LOGIC := '0';               -- Signal de reinitialisation
    signal start     : STD_LOGIC := '0';               -- Signal de demarrage
    signal n         : STD_LOGIC_VECTOR(7 downto 0) := (others => '0'); -- Valeur d'entree
    signal fact      : STD_LOGIC_VECTOR(18 downto 0);   -- Resultat de la factorielle
    signal done_flag : STD_LOGIC;                      -- Indicateur de fin de calcul

    -- Declaration du composant factoriel
    component factoriel
        Port (
            clk       : in  STD_LOGIC;                 -- Horloge
            rst       : in  STD_LOGIC;                 -- Reinitialisation
            start     : in  STD_LOGIC;                 -- Demarrage
            n         : in  STD_LOGIC_VECTOR(7 downto 0); -- Entree n
            fact      : out STD_LOGIC_VECTOR(18 downto 0); -- Resultat n!
            done_flag : out STD_LOGIC                  -- Signal de fin
        );
    end component;

begin
    -- Instanciation de l'entite factorielle dans le testbench
    uut: factoriel port map (
        clk       => clk,
        rst       => rst,
        start     => start,
        n         => n,
        fact      => fact,
        done_flag => done_flag
    );

    -- Processus pour generer l'horloge
    clk_process : process
    begin
        clk <= '0';
        wait for 10 ns;
        clk <= '1';
        wait for 10 ns;
    end process;

    -- Processus pour appliquer les stimuli au circuit
    stimulus_process : process
    begin
        -- Reinitialisation initiale
        rst <= '1';
        start <= '0';
        n <= (others => '0'); -- Initialisation avec n = 0
        wait for 20 ns;
        rst <= '0'; -- Fin de la reinitialisation
        wait for 1000 ns;

        -- Test avec n = 1
        start <= '1';
        n <= "00000001"; -- n = 1
        wait for 20 ns;
        start <= '0';
        wait for 1000 ns; -- Attendre la fin du calcul

        -- Test avec n = 2
        start <= '1';
        n <= "00000010"; -- n = 2
        wait for 20 ns;
        start <= '0';
        wait for 1000 ns; -- Attendre la fin du calcul

        -- Test avec n = 3
        start <= '1';
        n <= "00000011"; -- n = 3
        wait for 20 ns;
        start <= '0';
        wait for 1000 ns; -- Attendre la fin du calcul

        -- Test avec n = 4
        start <= '1';
        n <= "00000100"; -- n = 4
        wait for 20 ns;
        start <= '0';
        wait for 1000 ns; -- Attendre la fin du calcul

        -- Test avec n = 5
        start <= '1';
        n <= "00000101"; -- n = 5
        wait for 20 ns;
        start <= '0';
        wait for 1000 ns; -- Attendre la fin du calcul

         -- Test avec n = 6
        start <= '1';
        n <= "00000110"; -- n = 6
        wait for 20 ns;
        start <= '0';
        wait for 1000 ns; -- Attendre la fin du calcul
        
         -- Test avec n = 7
        start <= '1';
        n <= "00000111"; -- n = 7
        wait for 20 ns;
        start <= '0';
        wait for 1000 ns; -- Attendre la fin du calcul
        
         -- Test avec n = 8
        start <= '1';
        n <= "00001000"; -- n = 8
        wait for 20 ns;
        start <= '0';
        wait for 1000 ns; -- Attendre la fin du calcul
        
         -- Test avec n = 9
        start <= '1';
        n <= "00001001"; -- n = 9
        wait for 20 ns;
        start <= '0';
        wait for 1000 ns; -- Attendre la fin du calcul

        -- Terminer la simulation
        wait;
    end process;

end Behavioral;
