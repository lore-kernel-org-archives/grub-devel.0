Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jg4yL-0000qZ-0S
	for mharc-grub-devel@gnu.org; Tue, 02 Jun 2020 07:20:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34390)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@surgut.co.uk>)
 id 1jg4yJ-0000nG-5Q
 for grub-devel@gnu.org; Tue, 02 Jun 2020 07:20:43 -0400
Received: from mail-oi1-f193.google.com ([209.85.167.193]:45041)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@surgut.co.uk>)
 id 1jg4yI-0001i7-4X
 for grub-devel@gnu.org; Tue, 02 Jun 2020 07:20:42 -0400
Received: by mail-oi1-f193.google.com with SMTP id x202so11213782oix.11
 for <grub-devel@gnu.org>; Tue, 02 Jun 2020 04:20:40 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=RigGvMEhWLTHNjKn7j8J1z92Lfudln7dsQJLm2DG4Hk=;
 b=Nwa3UpbFX8mDt+zjwT3MwgxF6bNYKxN7eM2Zxn05vBTkYDVaJn4uW0a+Gs2TiaohOE
 vuy2RKIWTbIpAu9XNfXMVrV3Cpz+tsN6EL3DCAcgDIvReBRZC+40ImS2zbq+FKhl/NmL
 ma8ol3fGQYPqRghccDI49cutWuUwqv9fFrtC7CrIeDr2JCohm0fk2Bjeey386gVRc5r7
 YXEEAP3jzV5KcNdRUUi21LJPyNs5qvTMwCDungRAgdVlMzqjd4ySkHxC39pieeoUo2Zu
 cGjPOYw/QZoUCk2y6VrSLbWDJ+6HtYUGX5nXt/5tW6lVxp/pZBh0SwhvEXFH8WEgDPU6
 Rrig==
X-Gm-Message-State: AOAM532+D7fAy9MHfAimy/ChRD6NWDKuArvSghsoONwyzEwv/Khur5FD
 i4uihWhCWWcWlCwsNGYBgLZuIdkAoYl5hTQZFC5v+Xez
X-Google-Smtp-Source: ABdhPJxVrYw9zv9Nk56AB90ja0ofFXFvskegkRcrPYIrLh1sqeSw59jvnrefkDqmLGpAT01dKAudvyqqhAbefMk93Q4=
X-Received: by 2002:aca:d510:: with SMTP id m16mr2686058oig.13.1591096839823; 
 Tue, 02 Jun 2020 04:20:39 -0700 (PDT)
MIME-Version: 1.0
References: <20200601130336.298101-1-chris.coulson@canonical.com>
 <CAEaD8JNLBRdm8E5gYtvbuCtM1YdSY7=0=2MG7TkgEasRO365HQ@mail.gmail.com>
In-Reply-To: <CAEaD8JNLBRdm8E5gYtvbuCtM1YdSY7=0=2MG7TkgEasRO365HQ@mail.gmail.com>
From: Dimitri John Ledkov <xnox@ubuntu.com>
Date: Tue, 2 Jun 2020 12:20:28 +0100
Message-ID: <CANBHLUiOMNc7MPXyxRCgBOtp5UZiV9QicH7QkP2Pxtqd7mCOfA@mail.gmail.com>
Subject: Re: [PATCH] disk/loopback: Don't verify loopback images
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=209.85.167.193;
 envelope-from=dimitri.ledkov@surgut.co.uk; helo=mail-oi1-f193.google.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/02 07:20:40
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Tue, 02 Jun 2020 11:20:43 -0000

On Tue, 2 Jun 2020 at 12:12, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
>
>
> On Mon, Jun 1, 2020, 15:21 Chris Coulson <chris.coulson@canonical.com> wrote:
>>
>> When a file is verified, the entire contents of the verified file are
>> loaded in to memory and retained until the file handle is closed. A
>> consequence of this is that opening a loopback image can incur a
>> significant memory cost.
>>
>> As loopback devices are just another disk implementation, don't treat
>> loopback images any differently to physical disk images, and skip
>> verification of them. Files opened from the filesystem within a loopback
>> image will still be passed to verifier modules where required.
>>
>> Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
>> ---
>>  grub-core/disk/loopback.c | 3 ++-
>>  1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/grub-core/disk/loopback.c b/grub-core/disk/loopback.c
>> index cdf9123fa..01267e577 100644
>> --- a/grub-core/disk/loopback.c
>> +++ b/grub-core/disk/loopback.c
>> @@ -93,7 +93,8 @@ grub_cmd_loopback (grub_extcmd_context_t ctxt, int argc, char **args)
>>      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
>>
>>    file = grub_file_open (args[1], GRUB_FILE_TYPE_LOOPBACK
>> -                        | GRUB_FILE_TYPE_NO_DECOMPRESS);
>> +                        | GRUB_FILE_TYPE_NO_DECOMPRESS |
>> +                        GRUB_FILE_TYPE_SKIP_SIGNATURE);
>
> Maybe the verifier should rather decide to skip verification if fuller type is loopback?

How would it be used then? For example, I imagine one can gpg sign the
.iso or a .squashfs and then assume everything inside it is trusted
(even if things inside are not signed).
However, I don't believe any verifier works this way today, nor not
sure it is desired versus signing individual things inside the
loopback device.

At the moment, without this patch, a lot of things break. It is common
to loopback mount .iso which currently eats all the RAM and machines
crash with out of memory. (I.e. loopback mounting 2.5GB .iso).
Similarly it is common to use things like WUBI, where .raw image file
is loopback mounted from NTFS. If one is doing secureboot and tpm is
present that again results in out of memory.

Taking the measurement / checksum / verifying the loopback device is
not a problem, but keeping it all in RAM is. And imho trusting
unsigned things inside verified loopback device is dubious too.

So yeah, probably it's something that verifiers should be able to
decide upon and perform intelligently. But at the moment, the only
practical answer for all of them is to skip.

-- 
Regards,

Dimitri.

