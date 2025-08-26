CREATE OR REPLACE FUNCTION update_addpt_email (
    p_code_value  VARCHAR2,   -- value from codes table
    p_new_email   VARCHAR2    -- new email address
) RETURN VARCHAR2
IS
    v_user_id  NUMBER;
BEGIN
    -- Step 1: Get user_id from codes table
    SELECT user_id
    INTO v_user_id
    FROM codes
    WHERE code_value = p_code_value;

    -- Step 2: Update email in target table
    UPDATE addpt_table
    SET addpt_email_address = p_new_email
    WHERE user_id = v_user_id;

    COMMIT;

    -- Step 3: Return success message
    RETURN 'Email updated successfully for user_id = ' || v_user_id;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'No user found for given code value: ' || p_code_value;

    WHEN OTHERS THEN
        RETURN 'Error occurred: ' || SQLERRM;
END update_addpt_email;
/
