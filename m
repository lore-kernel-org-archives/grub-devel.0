Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lGUmH-0001Pm-Oj
	for mharc-grub-devel@gnu.org; Sun, 28 Feb 2021 17:43:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36494)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lGUmG-0001OS-4R
 for grub-devel@gnu.org; Sun, 28 Feb 2021 17:43:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:43589)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lGUmB-0006BS-MR
 for grub-devel@gnu.org; Sun, 28 Feb 2021 17:43:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1614552177;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=KK07zpyWuiwkQtY7C8Or6YIgrVp8UkmkF+zPIx2dRE8=;
 b=esvQdZ/DY4mKD0wK7nA4ZxgnoMsSsrSmqlhcTe5mQfUbRI6QEQOgoEZ+gJYErcGEpf4f7i
 eNJ7wh5IAji8U5y4YMaE2SNf7zdgTGl/WHY1ly3vL+PcTFgE+yanzjMUu2m6vGVtMvipm9
 BvmJvV0a/Omzr4L/9Y0uj+K/YFZxxA4=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-5-Bz28wYeoMIqpsj92zWz0XA-1; Sun, 28 Feb 2021 17:42:51 -0500
X-MC-Unique: Bz28wYeoMIqpsj92zWz0XA-1
Received: by mail-wr1-f71.google.com with SMTP id l10so8407954wry.16
 for <grub-devel@gnu.org>; Sun, 28 Feb 2021 14:42:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=KK07zpyWuiwkQtY7C8Or6YIgrVp8UkmkF+zPIx2dRE8=;
 b=k0ZkhKhl/nir9PYEAhtow95zVSe8toKxcmSNTuxXqzgZC/H6FgamlRcjZwQvD/5DCo
 gzOcbYF2tBlGBGL+6+I015ucsseAUp0ndV+QKRVtglQ+PUiP/eYLEg9yo/YUebOfct1g
 qlk39OmZ1IIKZ2hX59/EpVjW4DBHX5uKUTMd99ERDp/PMRRJ9it67YVa+sl7uQLLcVSR
 h8Mlm8ocnV+nPXoonOrg2bgA7ydFJ+JHst4ndLIWhut57wiruVMlKiYuwhrxybyGtszw
 ShNUjxVvwU8AlT6ajGjMK/BYmguWd49fL8DinPvRVg46fSfcXvYbU22vBfTlzi/+dZ2a
 Ibfw==
X-Gm-Message-State: AOAM5306nml+UkeBsXPEDT23PSvBXKGh1Bxd195mXxEHIyBeeXDzpEP9
 czpBgMOGhTn23Ptm97J9S0ebqsZnpa6OclUIcd1uTUPIph+F5ANUdtehAyPFMkyPwkaKG5Kwi2S
 LZ96KduP9YCU=
X-Received: by 2002:a1c:e208:: with SMTP id z8mr2864346wmg.111.1614552170283; 
 Sun, 28 Feb 2021 14:42:50 -0800 (PST)
X-Google-Smtp-Source: ABdhPJw3/iYm5rOqQ83OBjJAL5HOnjsVaDla8aMiUvjIq9Zuysfr+XZSRV44ZHIWuTg/IBuLHpVd6A==
X-Received: by 2002:a1c:e208:: with SMTP id z8mr2864332wmg.111.1614552170036; 
 Sun, 28 Feb 2021 14:42:50 -0800 (PST)
Received: from [192.168.1.101] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id g9sm18894377wmq.25.2021.02.28.14.42.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 28 Feb 2021 14:42:49 -0800 (PST)
Subject: Re: [PATCH] tpm: Don't propagate measurement failures to the
 verifiers layer
To: The development of GNU GRUB <grub-devel@gnu.org>,
 James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>
References: <20210227230505.2024714-1-javierm@redhat.com>
 <f4c04090e2a0c9623197f5b23ff03a6ad53a1c96.camel@HansenPartnership.com>
 <93969746-c4e2-15a0-775e-7221043f2c7f@redhat.com>
 <7e7ff4df4f7829787387e18d33b13e0f990eed0f.camel@HansenPartnership.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <f11d046c-816b-33e5-0b16-2741f6e74bbf@redhat.com>
Date: Sun, 28 Feb 2021 23:42:48 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.7.0
MIME-Version: 1.0
In-Reply-To: <7e7ff4df4f7829787387e18d33b13e0f990eed0f.camel@HansenPartnership.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=216.205.24.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.248,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01,
 RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sun, 28 Feb 2021 22:43:04 -0000

On 2/28/21 7:25 PM, James Bottomley wrote:
> On Sun, 2021-02-28 at 18:58 +0100, Javier Martinez Canillas wrote:

[snip]

>> I don't see how that would be the case. For anyone doing measured
>> boot, they can check the TPM event log to verify what has been
>> measured during the boot path.
> 
> No, they can't ... that's the point, the log will no longer verify
> because of the failure.  That's why this is a break in the measurement

Yes, my point was that the attestation software can verify if there are
any gaps in the TPM logs due the failure to measure the boot components.

> chain.  If you're requesting verified boot, which is an opt-in by
> inserting the TPM grub module, this is an unrecoverable failure.
>

But it's not really optional, since most distros disable module loading
in GRUB if Secure Boot is enabled. Instead, a curated list of modules
are built-in the signed EFI binary. The tpm module is one of these that
we include in Fedora.

The other option would be to not include the tpm module, but that would
mean that users wanting to do measured boot will have to disable Secure
Boot. And usually people who care about TPM measurements are security
minded people who want to use it in conjunction with Secure Boot.
 
>>  It's up to attestation software to check that and not
>> be enforced by the bootloaders in my opinion.
>>
>> As far as I can tell there is nothing in the TCG specs that mention
>> that a failure to measure should prevent a system to boot.
> 
> The point I'm making are that the specs are somewhat badly written so
> as not to contemplate failure like this.  The reason a UEFI TCG event
> write fails in this case is probably because there is insufficient log
> space (if it were a TPM failure, it would have failed and been disabled
> early in the boot sequence).
> 
> The UEFI BIOS vendor is supposed to ensure enough space in the logs and
> if they don't the problem needs to be reported back to them.
>

I'm not arguing that EFI firmware vendors don't have to get reports about
broken TPM support and fix it. I'm just arguing that uses shouldn't be left
with a system that fails to boot due that.

Since we are logging the errors, users can verify if there were failures
with the TPM measurements and report back any issues that are found.

[snip] 

>> You are looking through the lenses of the people doing trusted boot
>> but what about those who are not? For them, they just updated GRUB
>> and now the machine doesn't boot.
> 
> The verifiers are optional ... if they just updated grub but don't
> intend to do a measured boot, why did they insert the grub tpm verifier
> module?
> 

It's not optional mentioned. By the way, is not only Fedora that uses this
approach but also other distros are carrying similar patches. For example
Ubuntu [0]. Their patch is slightly different in the sense that they don't
propagate any errors the that happens when calling the EFI firmware, while
we don't propagate any errors that happen when measuring, regardless of the
firmware interface.

Anyways, mainline is free to disagree with this approach and not take this
patch. But I don't think that any distro would trade preventing machines to
boot over the possibility of breaking the trusted boot chain.

So in that case, it would just be yet another patch that Fedora, Ubuntu (and
possibly others distros) will have to carry downstream in their packages.

[0]: https://git.launchpad.net/~ubuntu-core-dev/grub/+git/ubuntu/commit/?h=ubuntu&id=2460a6e237a

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


