Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nD6Gi-0000kv-3d
	for mharc-grub-devel@gnu.org; Thu, 27 Jan 2022 10:01:02 -0500
Received: from eggs.gnu.org ([209.51.188.92]:55930)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <hegatta@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>)
 id 1nD5jP-00023d-Pz
 for grub-devel@gnu.org; Thu, 27 Jan 2022 09:26:36 -0500
Received: from linux.microsoft.com ([13.77.154.182]:44206)
 by eggs.gnu.org with esmtp (Exim 4.90_1) (envelope-from
 <hegatta@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>)
 id 1nD5jE-0004Ab-LP
 for grub-devel@gnu.org; Thu, 27 Jan 2022 09:26:33 -0500
Received: by linux.microsoft.com (Postfix, from userid 1120)
 id 1D65520B6C61; Thu, 27 Jan 2022 06:26:14 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 1D65520B6C61
Received: from localhost (localhost [127.0.0.1])
 by linux.microsoft.com (Postfix) with ESMTP id 1BDFB30705DD;
 Thu, 27 Jan 2022 06:26:14 -0800 (PST)
Date: Thu, 27 Jan 2022 06:26:14 -0800 (PST)
From: Hernan Gatta
 <hegatta@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
To: Glenn Washburn <development@efficientek.com>
cc: Hernan Gatta <hegatta@linux.microsoft.com>, 
 The development of GNU GRUB <grub-devel@gnu.org>, 
 James Bottomley <jejb@linux.ibm.com>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>
Subject: Re: [PATCH 4/5] cryptodisk: Support key protectors
In-Reply-To: <20220124234237.2b961106@crass-HP-ZBook-15-G2>
Message-ID: <b3a149e-23a0-027-abf-e450dca110a7@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <1643033538-19024-1-git-send-email-hegatta@linux.microsoft.com>
 <1643033538-19024-5-git-send-email-hegatta@linux.microsoft.com>
 <20220124234237.2b961106@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII; format=flowed
Received-SPF: none client-ip=13.77.154.182;
 envelope-from=hegatta@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net;
 helo=linux.microsoft.com
X-Spam_score_int: -32
X-Spam_score: -3.3
X-Spam_bar: ---
X-Spam_report: (-3.3 / 5.0 requ) BAYES_00=-1.9, DKIM_ADSP_NXDOMAIN=0.9,
 NO_DNS_FOR_FROM=0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 27 Jan 2022 10:00:36 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 27 Jan 2022 14:26:36 -0000



On Mon, 24 Jan 2022, Glenn Washburn wrote:

> On Mon, 24 Jan 2022 06:12:17 -0800
> Hernan Gatta <hegatta@linux.microsoft.com> wrote:
>
>> From: Hernan Gatta <hegatta@microsoft.com>
>>
>> Add a new parameter to cryptomount to support the key protectors framework: -k.
>> This parameter is accepted whenever the cryptomount command is used to mount a
>> specific disk either via a disk specification (e.g., (hd0,gpt1)) or by UUID, but
>> not when disks are mounted in bulk (i.e., via -a or -b). The parameter is used
>> to automatically retrieve a key from the specified key protector.
>
> Why shouldn't key protectors be used to try to unlock all devices that
> a backend identified as being able to unlock? Specifically, can a key
> stored via the TPM be used for multiple devices? With respect to a
> future unencrypted keyfile protector, it is certainly the case that it
> can be applied to multiple devices.
>

I was wondering about this myself and was hoping to hear feedback on it. 
I'll remove the limitation as suggested.

>>
>> Signed-off-by: <Hernan Gatta hegatta@linux.microsoft.com>
>> ---
>>  Makefile.util.def           |  1 +
>>  grub-core/disk/cryptodisk.c | 21 ++++++++++++++++++++-
>>  2 files changed, 21 insertions(+), 1 deletion(-)
>>
>> diff --git a/Makefile.util.def b/Makefile.util.def
>> index f8b356c..39b53b3 100644
>> --- a/Makefile.util.def
>> +++ b/Makefile.util.def
>> @@ -35,6 +35,7 @@ library = {
>>    common = grub-core/kern/list.c;
>>    common = grub-core/kern/misc.c;
>>    common = grub-core/kern/partition.c;
>> +  common = grub-core/kern/protectors.c;
>>    common = grub-core/lib/crypto.c;
>>    common = grub-core/lib/json/json.c;
>>    common = grub-core/disk/luks.c;
>> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
>> index 4970973..176dd56 100644
>> --- a/grub-core/disk/cryptodisk.c
>> +++ b/grub-core/disk/cryptodisk.c
>> @@ -26,6 +26,7 @@
>>  #include <grub/file.h>
>>  #include <grub/procfs.h>
>>  #include <grub/partition.h>
>> +#include <grub/protector.h>
>>
>>  #ifdef GRUB_UTIL
>>  #include <grub/emu/hostdisk.h>
>> @@ -42,6 +43,7 @@ static const struct grub_arg_option options[] =
>>      {"all", 'a', 0, N_("Mount all."), 0, 0},
>>      {"boot", 'b', 0, N_("Mount all volumes with `boot' flag set."), 0, 0},
>>      {"password", 'p', 0, N_("Password to open volumes."), 0, ARG_TYPE_STRING},
>> +    {"protector", 'k', 0, N_("Unlock disk using the specified key protector."), 0, ARG_TYPE_STRING},
>
> This conflicts with the keyfile and detached header patch series as is.
> Ultimately, this is probably the right way to go and there will be an
> protector for using unencrypted keyfiles.
>
> Another option is to use -P for protectors and -k for keyfiles and have
> two separate methods of using unencrypted keyfiles. I generally don't
> like having two methods, the only benefit is that I believe the
> --keyfile method is more intuitive. To use the keyfile protector the
> user unfamiliar with these features will likely need to consult the
> documentation.
>
>>      {0, 0, 0, 0, 0, 0}
>>    };
>>
>> @@ -1160,6 +1162,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
>>  {
>>    struct grub_arg_list *state = ctxt->state;
>>    struct grub_cryptomount_args cargs = {0};
>> +  grub_err_t err;
>>
>>    if (argc < 1 && !state[1].set && !state[2].set)
>>      return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name required");
>> @@ -1167,12 +1170,28 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
>>    if (grub_cryptodisk_list == NULL)
>>      return grub_error (GRUB_ERR_BAD_MODULE, "no cryptodisk modules loaded");
>>
>> +  if (state[3].set && state[4].set) /* password and key protector */
>> +    return grub_error (GRUB_ERR_BAD_ARGUMENT,
>> +                       "a password and a key protector cannot both be set");
>> +
>> +  if (state[4].set && argc < 1) /* key protector */
>> +    return grub_error (GRUB_ERR_BAD_ARGUMENT,
>> +                       "key protectors require a device name or UUID");
>
> Referring to the my first comment, I think we can get rid of this if
> block.
>

Will do.

>> +
>>    if (state[3].set) /* password */
>>      {
>>        cargs.key_data = (grub_uint8_t *) state[3].arg;
>>        cargs.key_len = grub_strlen (state[3].arg);
>>      }
>>
>> +  if (state[4].set) /* key protector */
>> +    {
>> +      err = grub_key_protector_recover_key (state[4].arg, &cargs.key_data,
>> +                                                          &cargs.key_len);
>> +      if (err)
>> +        grub_printf_ (N_("Could not recover key from key protector.\n"));
>
> Why is this not returning with an error here? Is it believed that
> perhaps the device can be unlocked without recovering a key (even
> though the user explicitly specified that a key should be used?)?
>

Yes, the idea was to let the user type in a passphrase in case something 
goes wrong with the key protector.

Another idea would be to have a passphrase key protector and have it 
prompt for input. Then, a user would type instead:

cryptomount -k tpm2:... -k passphrase

In this way, the user can be explicit about what the expectations are. 
cryptomount would try the first protector and, if that fails, then try the 
second, then the third, and so on.

If a user were then to specify:

cryptomount -k tpm2:...

but no "-k passphrase", no fallback would be initiated.

Thoughts?

>> +    }
>> +
>>    if (state[0].set) /* uuid */
>>      {
>>        int found_uuid;
>> @@ -1385,7 +1404,7 @@ GRUB_MOD_INIT (cryptodisk)
>>  {
>>    grub_disk_dev_register (&grub_cryptodisk_dev);
>>    cmd = grub_register_extcmd ("cryptomount", grub_cmd_cryptomount, 0,
>> -			      N_("[-p password] <SOURCE|-u UUID|-a|-b>"),
>> +			      N_("[-p password] [-k protector[:args]] <SOURCE|-u UUID|-a|-b>"),
>
> This looks eerily similiar to what I proposed to James in response to
> his SEV patches[1]. As such, I am in favor of this syntax and it looks
> to me like a framework that James can use for his SEV series.
>
> Glenn
>
>>  			      N_("Mount a crypto device."), options);
>>    grub_procfs_register ("luks_script", &luks_script);
>>  }
>
> [1] https://lists.gnu.org/archive/html/grub-devel/2020-11/msg00105.html
>

Thank you,
Hernan

