Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nD6Gk-0000lA-LD
	for mharc-grub-devel@gnu.org; Thu, 27 Jan 2022 10:01:02 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58738)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <hegatta@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>)
 id 1nD5vm-00025g-Dm
 for grub-devel@gnu.org; Thu, 27 Jan 2022 09:39:22 -0500
Received: from linux.microsoft.com ([13.77.154.182]:45750)
 by eggs.gnu.org with esmtp (Exim 4.90_1) (envelope-from
 <hegatta@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>)
 id 1nD5vk-0005m4-Ht
 for grub-devel@gnu.org; Thu, 27 Jan 2022 09:39:22 -0500
Received: by linux.microsoft.com (Postfix, from userid 1120)
 id EC8B220B6C61; Thu, 27 Jan 2022 06:39:13 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com EC8B220B6C61
Received: from localhost (localhost [127.0.0.1])
 by linux.microsoft.com (Postfix) with ESMTP id EB1D030705DD;
 Thu, 27 Jan 2022 06:39:13 -0800 (PST)
Date: Thu, 27 Jan 2022 06:39:13 -0800 (PST)
From: Hernan Gatta
 <hegatta@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
To: James Bottomley <jejb@linux.ibm.com>
cc: development@efficientek.com, Hernan Gatta <hegatta@linux.microsoft.com>, 
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 4/5] cryptodisk: Support key protectors
In-Reply-To: <19c33bf87f813f3598664c24112b189456e3e170.camel@linux.ibm.com>
Message-ID: <157e415-e0db-c981-25d7-a5c5d7cc71e7@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <1643033538-19024-1-git-send-email-hegatta@linux.microsoft.com>
 <1643033538-19024-5-git-send-email-hegatta@linux.microsoft.com>
 <20220124234237.2b961106@crass-HP-ZBook-15-G2>
 <19c33bf87f813f3598664c24112b189456e3e170.camel@linux.ibm.com>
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
X-List-Received-Date: Thu, 27 Jan 2022 14:39:22 -0000



On Tue, 25 Jan 2022, James Bottomley wrote:

> On Mon, 2022-01-24 at 23:42 -0600, Glenn Washburn wrote:
>> On Mon, 24 Jan 2022 06:12:17 -0800
>> Hernan Gatta <hegatta@linux.microsoft.com> wrote:
> [...]
>>> +    }
>>> +
>>>    if (state[0].set) /* uuid */
>>>      {
>>>        int found_uuid;
>>> @@ -1385,7 +1404,7 @@ GRUB_MOD_INIT (cryptodisk)
>>>  {
>>>    grub_disk_dev_register (&grub_cryptodisk_dev);
>>>    cmd = grub_register_extcmd ("cryptomount", grub_cmd_cryptomount,
>>> 0,
>>> -			      N_("[-p password] <SOURCE|-u UUID|-a|-
>>> b>"),
>>> +			      N_("[-p password] [-k protector[:args]]
>>> <SOURCE|-u UUID|-a|-b>"),
>>
>> This looks eerily similiar to what I proposed to James in response to
>> his SEV patches[1]. As such, I am in favor of this syntax and it
>> looks to me like a framework that James can use for his SEV series.
>
> Well, I could, but I've got to say for a shell like system, which grub
> is, argument lists passed as a single argument always cause problems
> with quoting and interpolation.  if the protector needs additional
> arguments to initialize, then it should really be done as a separate
> module to avoid the arguments within argument problem, so
>
> protector_init [args]
> crtptomount -k protector ...
>
> means that [args] can use the standard arguments and doesn't have any
> internal quoting issues.
>

I agree that having nested argument lists can cause trouble, particularly 
for any future key protectors where escaping may be required.

As Glenn mentioned in his E-mail regarding the question of whether we 
should assume fallback on a passphrase, would you be in favor of a system 
where we do, say:

tpm2_protector_init [args]
sev_protector_init [args]

cryptomount -k sev,tpm2,passphrase

And then have cryptomount go through the list, falling back if protectors 
error out? (I'm not suggesting that the TPM2 and SEV protectors would be 
used simultaneously, I'm only using them as examples). Readily existing 
uses of cryptomount without -k would assume a passphrase protector by 
default where the user would be prompted in the usual way.

Another option would be to remove the -k parameter altogether and assume 
the order of execution on the basis of the initialization order of the 
protectors::

A_protector_init [args]
B_protector_init [args]
cryptomount  // Would try A then B

protectors_clear

B_protector_init [args]
cryptomount  // Would try B only

I like the first option best since it requires no global state.

Thoughts? Do you think that having the -k parameter as it is now would 
prevent you from using this patch series as it is for your purposes?

> James
>
>

Thank you,
Hernan

