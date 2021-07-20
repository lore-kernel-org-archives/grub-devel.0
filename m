Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m5wtN-0001BX-EF
	for mharc-grub-devel@gnu.org; Tue, 20 Jul 2021 17:03:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44420)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris.coulson@canonical.com>)
 id 1m5wtL-0001BF-Pj
 for grub-devel@gnu.org; Tue, 20 Jul 2021 17:03:03 -0400
Received: from smtp-relay-canonical-1.canonical.com ([185.125.188.121]:42438)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris.coulson@canonical.com>)
 id 1m5wtI-0002AJ-3F
 for grub-devel@gnu.org; Tue, 20 Jul 2021 17:03:03 -0400
Received: from [192.168.1.109] (95.172.237.253.ip.static.uno.uk.net
 [95.172.237.253])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPSA id 1C1EC40100; 
 Tue, 20 Jul 2021 21:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1626814975;
 bh=T95BzwXFtnJXYN7jrcuEsyQsGf7xhHmL4ax1rw4P+JY=;
 h=To:References:From:Subject:Message-ID:Date:MIME-Version:
 In-Reply-To:Content-Type;
 b=lWe4MTqNcw+So6nRnum/Cw4Fg9uqHq9oxrZEmflM4sFItvGeryn1TB5zigsC9lae0
 lQ/OYrj3bnxdwtHlQOeSJIaOFYXGGkfC9bMD6s1qE6uUOv18hHf7KXY/qoDDyqKCSL
 z6aEVS5+CpHJQNoBKZLgKBaZB9HlolwQDYTU8U/JHWHViUUsL2AhwJMOBScjOmIivQ
 rmhEqmLhN52tfZLPsXogf/BofQdXwBNDFbtKxlUPZYEA5O7/+1rB8fe7Jl+eEynCmM
 0BKY6KbuwTqqqDCyJrA4J4AqfpzWQCGn6qeLjxUYJxGEDvu9f9fSDWU1aOKepKiLgo
 eu+e7jLJdCWdQ==
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Paul Menzel <pmenzel@molgen.mpg.de>, Daniel Kiper <dkiper@net-space.pl>
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
 <20210302180204.23887-100-daniel.kiper@oracle.com>
 <95926be7-6247-4e06-0952-44ac4b6c57b1@molgen.mpg.de>
From: Chris Coulson <chris.coulson@canonical.com>
Subject: Re: [SECURITY PATCH 100/117] kern/parser: Fix a stack buffer overflow
Message-ID: <b229c277-67ed-bcaf-0238-c9a4b7834fbe@canonical.com>
Date: Tue, 20 Jul 2021 22:02:46 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
MIME-Version: 1.0
In-Reply-To: <95926be7-6247-4e06-0952-44ac4b6c57b1@molgen.mpg.de>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="xYNAMmpNQT8aVqOk9BFmPqsplE6dMUcz7"
Received-SPF: pass client-ip=185.125.188.121;
 envelope-from=chris.coulson@canonical.com;
 helo=smtp-relay-canonical-1.canonical.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 20 Jul 2021 21:03:04 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--xYNAMmpNQT8aVqOk9BFmPqsplE6dMUcz7
Content-Type: multipart/mixed; boundary="8c7HDp5kBWEyuL0HBcBHdjcoOF8MO7NdL";
 protected-headers="v1"
From: Chris Coulson <chris.coulson@canonical.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Paul Menzel <pmenzel@molgen.mpg.de>, Daniel Kiper <dkiper@net-space.pl>
Message-ID: <b229c277-67ed-bcaf-0238-c9a4b7834fbe@canonical.com>
Subject: Re: [SECURITY PATCH 100/117] kern/parser: Fix a stack buffer overflow
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
 <20210302180204.23887-100-daniel.kiper@oracle.com>
 <95926be7-6247-4e06-0952-44ac4b6c57b1@molgen.mpg.de>
In-Reply-To: <95926be7-6247-4e06-0952-44ac4b6c57b1@molgen.mpg.de>

--8c7HDp5kBWEyuL0HBcBHdjcoOF8MO7NdL
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

Hi,

Sorry for taking a while to look at this.

On 10/06/2021 12:55, Paul Menzel wrote:
> Dear Daniel, dear Chris,
>=20
>=20
> Am 02.03.21 um 19:01 schrieb Daniel Kiper:
>> From: Chris Coulson <chris.coulson@canonical.com>
>>
>> grub_parser_split_cmdline() expands variable names present in the
>> supplied
>> command line in to their corresponding variable contents and uses a 1 =
kiB
>> stack buffer for temporary storage without sufficient bounds checking.=
 If
>> the function is called with a command line that references a variable
>> with
>> a sufficiently large payload, it is possible to overflow the stack
>> buffer via tab completion, corrupt the stack frame and potentially
>> control execution.
>>
>> Fixes: CVE-2020-27749
>>
>> Reported-by: Chris Coulson <chris.coulson@canonical.com>
>> Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
>> Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
>> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>> ---
>> =C2=A0 grub-core/kern/parser.c | 110
>> +++++++++++++++++++++++++++++-------------------
>> =C2=A0 1 file changed, 67 insertions(+), 43 deletions(-)
>>
>> diff --git a/grub-core/kern/parser.c b/grub-core/kern/parser.c
>> index e010eaa1f..6ab7aa427 100644
>> --- a/grub-core/kern/parser.c
>> +++ b/grub-core/kern/parser.c
>> @@ -18,6 +18,7 @@
>> =C2=A0=C2=A0 */
>> =C2=A0 =C2=A0 #include <grub/parser.h>
>> +#include <grub/buffer.h>
>> =C2=A0 #include <grub/env.h>
>> =C2=A0 #include <grub/misc.h>
>> =C2=A0 #include <grub/mm.h>
>> @@ -107,8 +108,8 @@ check_varstate (grub_parser_state_t s)
>> =C2=A0 }
>> =C2=A0 =C2=A0 -static void
>> -add_var (char *varname, char **bp, char **vp,
>> +static grub_err_t
>> +add_var (grub_buffer_t varname, grub_buffer_t buf,
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_parser_state_t state, grub_p=
arser_state_t newstate)
>> =C2=A0 {
>> =C2=A0=C2=A0=C2=A0 const char *val;
>> @@ -116,31 +117,41 @@ add_var (char *varname, char **bp, char **vp,
>> =C2=A0=C2=A0=C2=A0 /* Check if a variable was being read in and the en=
d of the name
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 was reached.=C2=A0 */
>> =C2=A0=C2=A0=C2=A0 if (!(check_varstate (state) && !check_varstate (ne=
wstate)))
>> -=C2=A0=C2=A0=C2=A0 return;
>> +=C2=A0=C2=A0=C2=A0 return GRUB_ERR_NONE;
>> =C2=A0 -=C2=A0 *((*vp)++) =3D '\0';
>> -=C2=A0 val =3D grub_env_get (varname);
>> -=C2=A0 *vp =3D varname;
>> +=C2=A0 if (grub_buffer_append_char (varname, '\0') !=3D GRUB_ERR_NONE=
)
>> +=C2=A0=C2=A0=C2=A0 return grub_errno;
>> +
>> +=C2=A0 val =3D grub_env_get ((const char *) grub_buffer_peek_data (va=
rname));
>> +=C2=A0 grub_buffer_reset (varname);
>> =C2=A0=C2=A0=C2=A0 if (!val)
>> -=C2=A0=C2=A0=C2=A0 return;
>> +=C2=A0=C2=A0=C2=A0 return GRUB_ERR_NONE;
>> =C2=A0 =C2=A0=C2=A0=C2=A0 /* Insert the contents of the variable in th=
e buffer.=C2=A0 */
>> -=C2=A0 for (; *val; val++)
>> -=C2=A0=C2=A0=C2=A0 *((*bp)++) =3D *val;
>> +=C2=A0 return grub_buffer_append_data (buf, val, grub_strlen (val));
>> =C2=A0 }
>> =C2=A0 -static void
>> -terminate_arg (char *buffer, char **bp, int *argc)
>> +static grub_err_t
>> +terminate_arg (grub_buffer_t buffer, int *argc)
>> =C2=A0 {
>> -=C2=A0 if (*bp !=3D buffer && *((*bp) - 1) !=3D '\0')
>> -=C2=A0=C2=A0=C2=A0 {
>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 *((*bp)++) =3D '\0';
>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (*argc)++;
>> -=C2=A0=C2=A0=C2=A0 }
>> +=C2=A0 grub_size_t unread =3D grub_buffer_get_unread_bytes (buffer);
>> +
>> +=C2=A0 if (unread =3D=3D 0)
>> +=C2=A0=C2=A0=C2=A0 return GRUB_ERR_NONE;
>> +
>> +=C2=A0 if (*(const char *) grub_buffer_peek_data_at (buffer, unread -=
 1)
>> =3D=3D '\0')
>> +=C2=A0=C2=A0=C2=A0 return GRUB_ERR_NONE;
>> +
>> +=C2=A0 if (grub_buffer_append_char (buffer, '\0') !=3D GRUB_ERR_NONE)=

>> +=C2=A0=C2=A0=C2=A0 return grub_errno;
>> +
>> +=C2=A0 (*argc)++;
>> +
>> +=C2=A0 return GRUB_ERR_NONE;
>> =C2=A0 }
>> =C2=A0 =C2=A0 static grub_err_t
>> -process_char (char c, char *buffer, char **bp, char *varname, char **=
vp,
>> +process_char (char c, grub_buffer_t buffer, grub_buffer_t varname,
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 gru=
b_parser_state_t state, int *argc,
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 gru=
b_parser_state_t *newstate)
>> =C2=A0 {
>> @@ -153,12 +164,13 @@ process_char (char c, char *buffer, char **bp,
>> char *varname, char **vp,
>> =C2=A0=C2=A0=C2=A0=C2=A0 * not describe the variable anymore, write th=
e variable to
>> =C2=A0=C2=A0=C2=A0=C2=A0 * the buffer.
>> =C2=A0=C2=A0=C2=A0=C2=A0 */
>> -=C2=A0 add_var (varname, bp, vp, state, *newstate);
>> +=C2=A0 if (add_var (varname, buffer, state, *newstate) !=3D GRUB_ERR_=
NONE)
>> +=C2=A0=C2=A0=C2=A0 return grub_errno;
>> =C2=A0 =C2=A0=C2=A0=C2=A0 if (check_varstate (*newstate))
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 {
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (use)
>> -=C2=A0=C2=A0=C2=A0 *((*vp)++) =3D use;
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return grub_buffer_append_=
char (varname, use);
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
>> =C2=A0=C2=A0=C2=A0 else if (*newstate =3D=3D GRUB_PARSER_STATE_TEXT &&=

>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 state !=3D GRUB_PARSE=
R_STATE_ESC && grub_isspace (use))
>> @@ -167,10 +179,10 @@ process_char (char c, char *buffer, char **bp,
>> char *varname, char **vp,
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * Don't add more than=
 one argument if multiple
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * spaces are used.
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */
>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 terminate_arg (buffer, bp, argc);
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return terminate_arg (buffer, argc);
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
>> =C2=A0=C2=A0=C2=A0 else if (use)
>> -=C2=A0=C2=A0=C2=A0 *((*bp)++) =3D use;
>> +=C2=A0=C2=A0=C2=A0 return grub_buffer_append_char (buffer, use);
>> =C2=A0 =C2=A0=C2=A0=C2=A0 return GRUB_ERR_NONE;
>> =C2=A0 }
>> @@ -181,19 +193,22 @@ grub_parser_split_cmdline (const char *cmdline,
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 int *argc, char ***argv)
>> =C2=A0 {
>> =C2=A0=C2=A0=C2=A0 grub_parser_state_t state =3D GRUB_PARSER_STATE_TEX=
T;
>> -=C2=A0 /* XXX: Fixed size buffer, perhaps this buffer should be dynam=
ically
>> -=C2=A0=C2=A0=C2=A0=C2=A0 allocated.=C2=A0 */
>> -=C2=A0 char buffer[1024];
>> -=C2=A0 char *bp =3D buffer;
>> +=C2=A0 grub_buffer_t buffer, varname;
>> =C2=A0=C2=A0=C2=A0 char *rd =3D (char *) cmdline;
>> =C2=A0=C2=A0=C2=A0 char *rp =3D rd;
>> -=C2=A0 char varname[200];
>> -=C2=A0 char *vp =3D varname;
>> -=C2=A0 char *args;
>> =C2=A0=C2=A0=C2=A0 int i;
>> =C2=A0 =C2=A0=C2=A0=C2=A0 *argc =3D 0;
>> =C2=A0=C2=A0=C2=A0 *argv =3D NULL;
>> +
>> +=C2=A0 buffer =3D grub_buffer_new (1024);
>> +=C2=A0 if (buffer =3D=3D NULL)
>> +=C2=A0=C2=A0=C2=A0 return grub_errno;
>> +
>> +=C2=A0 varname =3D grub_buffer_new (200);
>> +=C2=A0 if (varname =3D=3D NULL)
>> +=C2=A0=C2=A0=C2=A0 goto fail;
>> +
>> =C2=A0=C2=A0=C2=A0 do
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 {
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (rp =3D=3D NULL || *rp =3D=
=3D '\0')
>> @@ -219,7 +234,7 @@ grub_parser_split_cmdline (const char *cmdline,
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 {
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_parser_state_t newstat=
e;
>> =C2=A0 -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (process_char (*rp, buffer, =
&bp, varname, &vp, state, argc,
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (process_char (*rp, buffer, varname=
, state, argc,
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 &newstate) !=3D GRUB_ERR_NONE)
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto fail;
>> =C2=A0 @@ -230,10 +245,12 @@ grub_parser_split_cmdline (const char *cm=
dline,
>> =C2=A0 =C2=A0=C2=A0=C2=A0 /* A special case for when the last characte=
r was part of a
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 variable.=C2=A0 */
>> -=C2=A0 add_var (varname, &bp, &vp, state, GRUB_PARSER_STATE_TEXT);
>> +=C2=A0 if (add_var (varname, buffer, state, GRUB_PARSER_STATE_TEXT) !=
=3D
>> GRUB_ERR_NONE)
>> +=C2=A0=C2=A0=C2=A0 goto fail;
>> =C2=A0 =C2=A0=C2=A0=C2=A0 /* Ensure that the last argument is terminat=
ed. */
>> -=C2=A0 terminate_arg (buffer, &bp, argc);
>> +=C2=A0 if (terminate_arg (buffer, argc) !=3D GRUB_ERR_NONE)
>> +=C2=A0=C2=A0=C2=A0 goto fail;
>> =C2=A0 =C2=A0=C2=A0=C2=A0 /* If there are no args, then we're done. */=

>> =C2=A0=C2=A0=C2=A0 if (!*argc)
>> @@ -242,38 +259,45 @@ grub_parser_split_cmdline (const char *cmdline,
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto out;
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
>> =C2=A0 -=C2=A0 /* Reserve memory for the return values.=C2=A0 */
>> -=C2=A0 args =3D grub_malloc (bp - buffer);
>> -=C2=A0 if (!args)
>> -=C2=A0=C2=A0=C2=A0 goto fail;
>> -=C2=A0 grub_memcpy (args, buffer, bp - buffer);
>> -
>> =C2=A0=C2=A0=C2=A0 *argv =3D grub_calloc (*argc + 1, sizeof (char *));=

>> =C2=A0=C2=A0=C2=A0 if (!*argv)
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto fail;
>> =C2=A0 =C2=A0=C2=A0=C2=A0 /* The arguments are separated with 0's, set=
up argv so it points to
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 the right values.=C2=A0 */
>> -=C2=A0 bp =3D args;
>> =C2=A0=C2=A0=C2=A0 for (i =3D 0; i < *argc; i++)
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 {
>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (*argv)[i] =3D bp;
>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 while (*bp)
>> -=C2=A0=C2=A0=C2=A0 bp++;
>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 bp++;
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 char *arg;
>> +
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (i > 0)
>> +=C2=A0=C2=A0=C2=A0 {
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (grub_buffer_advance_read_pos (buff=
er, 1) !=3D GRUB_ERR_NONE)
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto fail;
>> +=C2=A0=C2=A0=C2=A0 }
>> +
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 arg =3D (char *) grub_buffer_peek_data=
 (buffer);
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (arg =3D=3D NULL ||
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_buffer_advance_read_pos (buffer, =
grub_strlen (arg)) !=3D
>> GRUB_ERR_NONE)
>> +=C2=A0=C2=A0=C2=A0 goto fail;
>> +
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (*argv)[i] =3D arg;
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
>> =C2=A0 +=C2=A0 /* Keep memory for the return values. */
>> +=C2=A0 grub_buffer_take_data (buffer);
>> +
>> =C2=A0=C2=A0=C2=A0 grub_errno =3D GRUB_ERR_NONE;
>> =C2=A0 =C2=A0=C2=A0 out:
>> =C2=A0=C2=A0=C2=A0 if (rd !=3D cmdline)
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_free (rd);
>> +=C2=A0 grub_buffer_free (buffer);
>> +=C2=A0 grub_buffer_free (varname);
>> =C2=A0 =C2=A0=C2=A0=C2=A0 return grub_errno;
>> =C2=A0 =C2=A0=C2=A0 fail:
>> =C2=A0=C2=A0=C2=A0 grub_free (*argv);
>> -=C2=A0 grub_free (args);
>> =C2=A0=C2=A0=C2=A0 goto out;
>> =C2=A0 }
>> =C2=A0=20
>=20
> This commit causes a regresses. Building it as a coreboot payload with
> `-Os`, it crashes in QEMU. I am using Debian sid/unstable with GCC 10.2=
=2E
>=20
> =C2=A0=C2=A0=C2=A0 $ gcc --version | head -1
> =C2=A0=C2=A0=C2=A0 gcc (Debian 10.2.1-6) 10.2.1 20210110
>=20
> Build the payload `default_payload.elf`.
>=20
> =C2=A0=C2=A0=C2=A0 $ rm -rf build && mkdir build && cd build && ../conf=
igure CFLAGS=3D-O2
> TARGET_CFLAGS=3D-Os --with-platform=3Dcoreboot --with-platform=3Dcorebo=
ot
> --enable-boot-time --disable-werror && make -j4 && make
> default_payload.elf && cd ..
>=20
> Clone coreboot, run `make menuconfig`, increase the ROM size to 2 MB an=
d
> under *Payload* choose *Add a payload (An ELF executable payload)*, and=

> select `default_payload.elf`. Run `make -j$(nproc)` and run the image i=
n
> QEMU:
>=20
> =C2=A0=C2=A0=C2=A0 $ qemu-system-i386 -enable-kvm -m 2G -bios build/cor=
eboot.rom
> -serial stdio
>=20
> Notice:
>=20
> ```
> [=E2=80=A6]
> BS: BS_PAYLOAD_LOAD run times (exec / console): 44 / 12 ms
> Jumping to boot code at 0x00009000(0x7ffa1000)
> CPU Index 0 - APIC 0 Unexpected Exception:6 @ 10:00009016 - Halting
> Code: 0 eflags: 00010002 cr2: 00000000
> eax: 00000000 ebx: 7ffc39a4 ecx: 0001a9f8 edx: 000000ff
> edi: 0000000b esi: 000001e4 ebp: 7ffc8fd8 esp: 7ffc8f7c
>=20
> 0x00008fd0:=C2=A0=C2=A0=C2=A0 00 00 00 00 00 00 00 00
> 0x00008fd8:=C2=A0=C2=A0=C2=A0 00 00 00 00 00 00 00 00
> 0x00008fe0:=C2=A0=C2=A0=C2=A0 00 00 00 00 00 00 00 00
> 0x00008fe8:=C2=A0=C2=A0=C2=A0 00 00 00 00 00 00 00 00
> 0x00008ff0:=C2=A0=C2=A0=C2=A0 00 00 00 00 00 00 00 00
> 0x00008ff8:=C2=A0=C2=A0=C2=A0 00 00 00 00 00 00 00 00
> 0x00009000:=C2=A0=C2=A0=C2=A0 52 52 68 f8 a9 01 00 6a
> 0x00009008:=C2=A0=C2=A0=C2=A0 0b e8 23 cd 00 00 83 c4
> 0x00009010:=C2=A0=C2=A0=C2=A0 10 a0 00 00 00 00 0f 0b
> 0x00009018:=C2=A0=C2=A0=C2=A0 51 51 68 0a aa 01 00 6a
> 0x00009020:=C2=A0=C2=A0=C2=A0 0b e8 0b cd 00 00 83 c4
> 0x00009028:=C2=A0=C2=A0=C2=A0 10 eb e6 90 bc f0 ff 07
> 0x00009030:=C2=A0=C2=A0=C2=A0 00 e9 64 d7 00 00 66 90
> 0x00009038:=C2=A0=C2=A0=C2=A0 02 b0 ad 1b 02 00 00 00
> 0x00009040:=C2=A0=C2=A0=C2=A0 fc 4f 52 e4 55 57 56 53
> 0x00009048:=C2=A0=C2=A0=C2=A0 83 ec 1c 8b 4c 24 30 8b
> 0x7ffc8ff8:=C2=A0=C2=A0=C2=A0 0x7ffc33e0
> 0x7ffc8ff4:=C2=A0=C2=A0=C2=A0 0xdeadbeef
> 0x7ffc8ff0:=C2=A0=C2=A0=C2=A0 0xdeadbeef
> 0x7ffc8fec:=C2=A0=C2=A0=C2=A0 0x7ffaa05f
> 0x7ffc8fe8:=C2=A0=C2=A0=C2=A0 0xdeadbeef
> 0x7ffc8fe4:=C2=A0=C2=A0=C2=A0 0xdeadbeef
> 0x7ffc8fe0:=C2=A0=C2=A0=C2=A0 0xdeadbeef
> 0x7ffc8fdc:=C2=A0=C2=A0=C2=A0 0x7ffaa05f
> 0x7ffc8fd8:=C2=A0=C2=A0=C2=A0 0x7ffdcfe8 <-ebp
> 0x7ffc8fd4:=C2=A0=C2=A0=C2=A0 0x7ffc9000
> 0x7ffc8fd0:=C2=A0=C2=A0=C2=A0 0x00000000
> 0x7ffc8fcc:=C2=A0=C2=A0=C2=A0 0x00000000
> 0x7ffc8fc8:=C2=A0=C2=A0=C2=A0 0x7ffc8ff0
> 0x7ffc8fc4:=C2=A0=C2=A0=C2=A0 0xdeadbeef
> 0x7ffc8fc0:=C2=A0=C2=A0=C2=A0 0xdeadbeef
> 0x7ffc8fbc:=C2=A0=C2=A0=C2=A0 0x7ffae54a
> 0x7ffc8fb8:=C2=A0=C2=A0=C2=A0 0x7ffc8fd8
> 0x7ffc8fb4:=C2=A0=C2=A0=C2=A0 0x0000000b
> 0x7ffc8fb0:=C2=A0=C2=A0=C2=A0 0x00000000
> 0x7ffc8fac:=C2=A0=C2=A0=C2=A0 0x7ffae55e
> 0x7ffc8fa8:=C2=A0=C2=A0=C2=A0 0x7ffc39a4
> 0x7ffc8fa4:=C2=A0=C2=A0=C2=A0 0x0000000b
> 0x7ffc8fa0:=C2=A0=C2=A0=C2=A0 0x000001b8
> 0x7ffc8f9c:=C2=A0=C2=A0=C2=A0 0x7ffae401
> 0x7ffc8f98:=C2=A0=C2=A0=C2=A0 0x7ffc3978
> 0x7ffc8f94:=C2=A0=C2=A0=C2=A0 0x18cd145c
> 0x7ffc8f90:=C2=A0=C2=A0=C2=A0 0x0000007b
> 0x7ffc8f8c:=C2=A0=C2=A0=C2=A0 0x7ffa1000
> 0x7ffc8f88:=C2=A0=C2=A0=C2=A0 0x00009000
> 0x7ffc8f84:=C2=A0=C2=A0=C2=A0 0x00000000
> 0x7ffc8f80:=C2=A0=C2=A0=C2=A0 0x7ffa1000
> 0x7ffc8f7c:=C2=A0=C2=A0=C2=A0 0x7ffb040d <-esp
> ```
>=20
I could reproduce this issue but it's a bit of a pain to debug. I had a
look at some of the coreboot documentation, but I'm not sure if there's
a nice way to debug issues like this.

This is just speculation, but one thing I've noticed that happens with
this patch is that gcc now emits a .text.unlikely section containing
part of terminate_arg when compiling grub-core/kern/parser.c. If I pass
-fno-reorder-functions to gcc, then this code gets emitted to the .text
section instead and the resulting grub binary seems to load fine. This
might suggest that perhaps this code is getting omitted from the final
binary, but I'm not sure yet how that would happen.

Cheers
- Chris

>=20
> Kind regards,
>=20
> Paul
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--8c7HDp5kBWEyuL0HBcBHdjcoOF8MO7NdL--

--xYNAMmpNQT8aVqOk9BFmPqsplE6dMUcz7
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEERN//5MGgCOgyKeIFYR+97NWUbg8FAmD3OfcACgkQYR+97NWU
bg9wiwgApUbaRXTb2fMkPmtpAvkgDLLaHFbxDtBmrr9jXWccUO2E4apvSm34J/8X
AIbNvhg58k4xQ1QAw37L568+sHwjP51us+KJkO21ByvRgpmAc2foymXRQRXKs//I
XzfWxkES6IyDGIHmKNddaUp4aU8q77ZDdH60s8fb9jw8HzY5r657lzJJ4lzc1L6C
czH9OGmdHPpgP8VfL6y63Hjj4RgaoPqADfbnNqRUkn2oDwWm/kJmjrKx5M8o8pEC
I1vb8ShrKi9pI5/7lnaF+6wkQbsxciE8DrUgTyPXJbu3QIf/VvBhk0itbqlUOcsg
eLMvRV9timYDbaJ4e+/WePEuuHuUyQ==
=Puug
-----END PGP SIGNATURE-----

--xYNAMmpNQT8aVqOk9BFmPqsplE6dMUcz7--

