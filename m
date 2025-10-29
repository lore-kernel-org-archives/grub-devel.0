Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 89D42CCF9EB
	for <grub-devel@archiver.kernel.org>; Wed, 29 Oct 2025 12:34:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vE5Mz-0000eu-49; Wed, 29 Oct 2025 08:33:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrea.postiglione@gmail.com>)
 id 1vE5Mn-0000Zy-Ur
 for grub-devel@gnu.org; Wed, 29 Oct 2025 08:33:36 -0400
Received: from mail-qv1-xf36.google.com ([2607:f8b0:4864:20::f36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <andrea.postiglione@gmail.com>)
 id 1vE5Mi-00013h-2o
 for grub-devel@gnu.org; Wed, 29 Oct 2025 08:33:28 -0400
Received: by mail-qv1-xf36.google.com with SMTP id
 6a1803df08f44-87c148fb575so71241696d6.2
 for <grub-devel@gnu.org>; Wed, 29 Oct 2025 05:33:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1761741199; x=1762345999; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=qv6Jqta1ncSmV58aTZUOOoGz9sFQTMn591WQqCxigRM=;
 b=XhGc+vfqmyYNk2gjpwAwVqnFT2VFnQ275t8YDaQciEoDhl7t7Qz4evafUAMSez8fSm
 bi43Gq/IAj8VgQGcLLOeN90e+uBSxayWUFIyMP02+ix3m4qhbMeE0askcT++N4tcvEsT
 K1mrSLmvI1as6FZg5LUhnuj9W7h1AYyRa/qkzh/na2zl0z9ltp/xDx8dD5d/r74Pdfc6
 Bb+XnEJsfxydnQEMufK01ThmU74qbeHkHH/duJOSMDjO8HiqskMUjkyDBLYE9zq7BhaZ
 VjaIXTjCVUpBur21T3FzZ/Kh2sPydAaNQ3aqWicfOM5B7+La3TmSumimOSUfFvGHK38C
 IWDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761741199; x=1762345999;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=qv6Jqta1ncSmV58aTZUOOoGz9sFQTMn591WQqCxigRM=;
 b=HtlaTvRfBxWUzExNgWmnU7/z8hzIT/p3URjSec5CvKu9yaPp3ByxA0GHUlRnOJxIgj
 VuQ1/gDCZAxy9nZii7PGZIa34ybqsJSdXdFHDp9Fsc6xNc2mnfOW06IIakiTQK0uFXxT
 yMb22MnDBQxciy1rxdAZvX7JeALKuK7GQKuUg5j19UtwbskA715U26jaWqwj7GOGfqfP
 LOakZ3oP0qXs+rzygCKlQurrIlWSKdn3id+eX1YAsjWbDHoeJT3jk4ZFoHOnEYwTXF79
 u2nV/2OokadrDuSdlTgHJaSOIln29xuKwYkatobehglIjPUj4Aq20d+PylD7SNpZ4GLN
 ztqw==
X-Gm-Message-State: AOJu0Yy6t64dPjRGKpKZbYGY1MIS06h43htrIBeDfVYpdp+T9z/LKls4
 vGUNb9YmNSNwqd+t98hLnRzgu1ePXAoasXwAztpuzgrR763XSWIuWH27OAmmY5OSX0mVasgNCFa
 oc3lfVmj4xh3yRJyB/UAjfWmoPsWS5KLCCz+9sEI=
X-Gm-Gg: ASbGncsDal78t73ct/3MCDI8FGQ8MrvGhM298x3umMOndMag5AFCJvTzsqz5EK4rQk/
 Z1elr5idCSmlONZqTx1hlzokJMHjPuK1txX6v3t9o2LJ78YVHyFw8NekT2N/y1ZKQYHsyaCkic6
 0QYwch/QmcGoGzcxBQakYVL7VIaYs2GWJxalcAni0FNNzB45u3TiX0NNHrWrueoLzOAy7/T7um/
 iQRbLNzFQTMiKjWS/5QhKmd5b6rzib7W1OjQLXoyojDjuvpNztqoGvCKcX4DDRR9dIkRDQf7R/f
 Bd7jO/F+JJS9a1XYKoRFnyl/0jlCr6V7EE9LFvZK
X-Google-Smtp-Source: AGHT+IFugrWrYeE95pzh3e6zCcmkg7aBG1LNOaurYunLs/KPsG1ukowVf+gpckgERMHDMfGHI2+CQoNocFgTa55EeFQ=
X-Received: by 2002:a05:6214:b6e:b0:87c:26eb:f804 with SMTP id
 6a1803df08f44-88009c05005mr33441696d6.56.1761741199005; Wed, 29 Oct 2025
 05:33:19 -0700 (PDT)
MIME-Version: 1.0
References: <CAC276c=G6TS7kOB=3O4Pz8q8M4rFHaw21YKQ+o3_PWsLzzoGWQ@mail.gmail.com>
 <20251014141931.67vjwyxcrtqryz2u@tomti.i.net-space.pl>
 <CAC276cngwEV5f27EN60ywgMB6Mtp9DOm8-2HWwvvew1LPtJQcg@mail.gmail.com>
In-Reply-To: <CAC276cngwEV5f27EN60ywgMB6Mtp9DOm8-2HWwvvew1LPtJQcg@mail.gmail.com>
From: Andrea Postiglione <andrea.postiglione@gmail.com>
Date: Wed, 29 Oct 2025 12:33:05 +0000
X-Gm-Features: AWmQ_bn7RlxPJ9oDlvC15_-jQVKd_5lAVreOQn9u0adniOs18KV2vZOHviLQUjY
Message-ID: <CAC276cnEqLuV=vUprkKbym-mw9WvJKWbMv=vu2kKA_PA0N1LAw@mail.gmail.com>
Subject: Re: grub argon2 gpl rewrite
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::f36;
 envelope-from=andrea.postiglione@gmail.com; helo=mail-qv1-xf36.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============0143930318726228991=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0143930318726228991==
Content-Type: multipart/alternative; boundary="0000000000005a5c4506424b56fa"

--0000000000005a5c4506424b56fa
Content-Type: text/plain; charset="UTF-8"

Hi Daniel,

livecd / # grub-mkconfig -o /boot/grub/grub.cfg
Generating grub configuration file ...
Found linux image: /boot/kernel-6.17.5-gentoo-dist
Found initrd image: /boot/initramfs-6.17.5-gentoo-dist.img
/usr/sbin/grub-probe: errore: impossibile montare il volume cifrato
"/dev/md1":
/var/tmp/portage/sys-boot/grub-2.14_rc1/work/grub-2.14~rc1/grub-core/kern/disk.c:grub_disk_open:240:disco
"md1" non trovato.
You have a memory leak (not released memory pool):
[0x55c8fad82260] dtree
Internal error: Unreleased memory pool(s) found.
/usr/sbin/grub-probe: errore: impossibile montare il volume cifrato
"/dev/md1":
/var/tmp/portage/sys-boot/grub-2.14_rc1/work/grub-2.14~rc1/grub-core/kern/disk.c:grub_disk_open:240:disco
"md1" non trovato.
You have a memory leak (not released memory pool):
[0x55b9a0f06260] dtree
Internal error: Unreleased memory pool(s) found.
/usr/sbin/grub-probe: errore: impossibile montare il volume cifrato
"/dev/md1":
/var/tmp/portage/sys-boot/grub-2.14_rc1/work/grub-2.14~rc1/grub-core/kern/disk.c:grub_disk_open:240:disco
"md1" non trovato.
You have a memory leak (not released memory pool):
[0x55a0c7c2f260] dtree
Internal error: Unreleased memory pool(s) found.
Warning: os-prober will not be executed to detect other bootable partitions.
Systems on them will not be added to the GRUB boot configuration.
Check GRUB_DISABLE_OS_PROBER documentation entry.
Adding boot menu entry for UEFI Firmware Settings ...
done

done
livecd / # grub-probe -d /dev/md1
grub-probe: errore:
/var/tmp/portage/sys-boot/grub-2.14_rc1/work/grub-2.14~rc1/grub-core/kern/disk.c:grub_disk_open:240:disco
"md1" non trovato.

livecd / # grub-probe --version
grub-probe (GRUB) 2.14~rc1





Il giorno mer 29 ott 2025 alle ore 10:06 Andrea Postiglione <
andrea.postiglione@gmail.com> ha scritto:

> Hi Daniel,
> I'm installing Gentoo on a laptop and will try using grub from git master since I saw you merged. Out of curiosity, does grub-install also work, or do I have to use grub-mkimage?
>
>
> Thanks
>
> Andrea Postiglione
>
>
>
> Il giorno mar 14 ott 2025 alle ore 16:19 Daniel Kiper <dkiper@net-space.pl>
> ha scritto:
>
>> Hi Andrea,
>>
>> On Mon, Oct 13, 2025 at 06:18:38PM +0200, Andrea Postiglione wrote:
>> > Hi,
>> > please can you try these patch if it can help you
>>
>> FYI, I am looking at this patch set:
>>   https://lore.kernel.org/grub-devel/20250902071805.2584-1-glin@suse.com/
>>
>> Please test it if you can.
>>
>> Daniel
>>
>

--0000000000005a5c4506424b56fa
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi Daniel,</div><div><br></div><div><span style=3D"fo=
nt-family:monospace"><span style=3D"font-weight:bold;color:rgb(255,84,84);b=
ackground-color:rgb(255,255,255)">livecd</span><span style=3D"font-weight:b=
old;color:rgb(84,84,255);background-color:rgb(255,255,255)"> / #</span><spa=
n style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255)"> grub-mkconf=
ig -o /boot/grub/grub.cfg</span><span style=3D"color:rgb(0,0,0);background-=
color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">Generating grub configuration file ...</span><span style=3D"color:rgb(0,=
0,0);background-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">Found linux image: /boot/kernel-6.17.5-gentoo-dist</span><span style=3D"=
color:rgb(0,0,0);background-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">Found initrd image: /boot/initramfs-6.17.5-gentoo-dist.img</span><span s=
tyle=3D"color:rgb(0,0,0);background-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">/usr/sbin/grub-probe: errore: impossibile montare il volume cifrato &quo=
t;/dev/md1&quot;: /var/tmp/portage/sys-boot/grub-2.14_rc1/work/grub-2.14~rc=
1/grub-core/kern/disk.c:grub_disk_open:240:disco &quot;md1&quot; non trovat=
o.</span><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255)"=
>
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">You have a memory leak (not released memory pool):</span><span style=3D"=
color:rgb(0,0,0);background-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)"> [0x55c8fad82260] dtree</span><span style=3D"color:rgb(0,0,0);background=
-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">Internal error: Unreleased memory pool(s) found.</span><span style=3D"co=
lor:rgb(0,0,0);background-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">/usr/sbin/grub-probe: errore: impossibile montare il volume cifrato &quo=
t;/dev/md1&quot;: /var/tmp/portage/sys-boot/grub-2.14_rc1/work/grub-2.14~rc=
1/grub-core/kern/disk.c:grub_disk_open:240:disco &quot;md1&quot; non trovat=
o.</span><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255)"=
>
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">You have a memory leak (not released memory pool):</span><span style=3D"=
color:rgb(0,0,0);background-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)"> [0x55b9a0f06260] dtree</span><span style=3D"color:rgb(0,0,0);background=
-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">Internal error: Unreleased memory pool(s) found.</span><span style=3D"co=
lor:rgb(0,0,0);background-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">/usr/sbin/grub-probe: errore: impossibile montare il volume cifrato &quo=
t;/dev/md1&quot;: /var/tmp/portage/sys-boot/grub-2.14_rc1/work/grub-2.14~rc=
1/grub-core/kern/disk.c:grub_disk_open:240:disco &quot;md1&quot; non trovat=
o.</span><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255)"=
>
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">You have a memory leak (not released memory pool):</span><span style=3D"=
color:rgb(0,0,0);background-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)"> [0x55a0c7c2f260] dtree</span><span style=3D"color:rgb(0,0,0);background=
-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">Internal error: Unreleased memory pool(s) found.</span><span style=3D"co=
lor:rgb(0,0,0);background-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">Warning: os-prober will not be executed to detect other bootable partiti=
ons.</span><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">Systems on them will not be added to the GRUB boot configuration.</span>=
<span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">Check GRUB_DISABLE_OS_PROBER documentation entry.</span><span style=3D"c=
olor:rgb(0,0,0);background-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">Adding boot menu entry for UEFI Firmware Settings ...</span><span style=
=3D"color:rgb(0,0,0);background-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">done</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,=
255,255)"></span><br></span></div><div>






<span style=3D"font-family:monospace"><span style=3D"color:rgb(0,0,0);backg=
round-color:rgb(255,255,255)">done</span><span style=3D"color:rgb(0,0,0);ba=
ckground-color:rgb(255,255,255)">
</span><br><span style=3D"font-weight:bold;color:rgb(255,84,84);background-=
color:rgb(255,255,255)">livecd</span><span style=3D"font-weight:bold;color:=
rgb(84,84,255);background-color:rgb(255,255,255)"> / #</span><span style=3D=
"color:rgb(0,0,0);background-color:rgb(255,255,255)"> grub-probe -d /dev/md=
1</span><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">grub-probe: errore: /var/tmp/portage/sys-boot/grub-2.14_rc1/work/grub-2.=
14~rc1/grub-core/kern/disk.c:grub_disk_open:240:disco &quot;md1&quot; non t=
rovato.</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,=
255,255)"></span><br></span>






<span style=3D"font-family:monospace"><span style=3D"font-weight:bold;color=
:rgb(255,84,84);background-color:rgb(255,255,255)">livecd</span><span style=
=3D"font-weight:bold;color:rgb(84,84,255);background-color:rgb(255,255,255)=
"> / #</span><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,2=
55)"> grub-probe --version</span><span style=3D"color:rgb(0,0,0);background=
-color:rgb(255,255,255)">
</span><br><span style=3D"color:rgb(0,0,0);background-color:rgb(255,255,255=
)">grub-probe (GRUB) 2.14~rc1</span><br><span style=3D"color:rgb(0,0,0);bac=
kground-color:rgb(255,255,255)">
</span><br></span>

<br></div><div><br><br></div></div><br><div class=3D"gmail_quote gmail_quot=
e_container"><div dir=3D"ltr" class=3D"gmail_attr">Il giorno mer 29 ott 202=
5 alle ore 10:06 Andrea Postiglione &lt;<a href=3D"mailto:andrea.postiglion=
e@gmail.com">andrea.postiglione@gmail.com</a>&gt; ha scritto:<br></div><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left=
:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div><div></=
div></div><div><div id=3D"m_-6801587603975312438gmail-tw-target"><div id=3D=
"m_-6801587603975312438gmail-kAz1tf"><div id=3D"m_-6801587603975312438gmail=
-tw-target-text-container" role=3D"text"><pre id=3D"m_-6801587603975312438g=
mail-tw-target-text" role=3D"text" style=3D"text-align:left" dir=3D"ltr" ar=
ia-label=3D"Testo tradotto: Hi Daniel,
I&#39;m installing Gentoo on a laptop and will try using grub from git mast=
er since I saw you merged. Out of curiosity, does grub-install also work, o=
r do I have to use grub-mkimage?"><span lang=3D"en">Hi Daniel,
I&#39;m installing Gentoo on a laptop and will try using grub from git mast=
er since I saw you merged. Out of curiosity, does grub-install also work, o=
r do I have to use grub-mkimage?<br><br><br></span></pre><pre id=3D"m_-6801=
587603975312438gmail-tw-target-text" role=3D"text" style=3D"text-align:left=
" aria-label=3D"Testo tradotto: Hi Daniel,
I&#39;m installing Gentoo on a laptop and will try using grub from git mast=
er since I saw you merged. Out of curiosity, does grub-install also work, o=
r do I have to use grub-mkimage?"><span lang=3D"en">Thanks<br></span></pre>=
<pre id=3D"m_-6801587603975312438gmail-tw-target-text" role=3D"text" style=
=3D"text-align:left" aria-label=3D"Testo tradotto: Hi Daniel,
I&#39;m installing Gentoo on a laptop and will try using grub from git mast=
er since I saw you merged. Out of curiosity, does grub-install also work, o=
r do I have to use grub-mkimage?"><span lang=3D"en">Andrea Postiglione</spa=
n></pre><pre id=3D"m_-6801587603975312438gmail-tw-target-text" role=3D"text=
" style=3D"text-align:left" aria-label=3D"Testo tradotto: Hi Daniel,
I&#39;m installing Gentoo on a laptop and will try using grub from git mast=
er since I saw you merged. Out of curiosity, does grub-install also work, o=
r do I have to use grub-mkimage?"><span lang=3D"en"><br></span></pre></div>=
</div></div></div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" cla=
ss=3D"gmail_attr">Il giorno mar 14 ott 2025 alle ore 16:19 Daniel Kiper &lt=
;<a href=3D"mailto:dkiper@net-space.pl" target=3D"_blank">dkiper@net-space.=
pl</a>&gt; ha scritto:<br></div><blockquote class=3D"gmail_quote" style=3D"=
margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-lef=
t:1ex">Hi Andrea,<br>
<br>
On Mon, Oct 13, 2025 at 06:18:38PM +0200, Andrea Postiglione wrote:<br>
&gt; Hi,<br>
&gt; please can you try these patch if it can help you<br>
<br>
FYI, I am looking at this patch set:<br>
=C2=A0 <a href=3D"https://lore.kernel.org/grub-devel/20250902071805.2584-1-=
glin@suse.com/" rel=3D"noreferrer" target=3D"_blank">https://lore.kernel.or=
g/grub-devel/20250902071805.2584-1-glin@suse.com/</a><br>
<br>
Please test it if you can.<br>
<br>
Daniel<br>
</blockquote></div>
</blockquote></div>

--0000000000005a5c4506424b56fa--


--===============0143930318726228991==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0143930318726228991==--

