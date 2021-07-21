Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m6C7k-0002aV-NI
	for mharc-grub-devel@gnu.org; Wed, 21 Jul 2021 09:18:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40318)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lennox84@gmail.com>)
 id 1m6Ana-000735-TQ
 for grub-devel@gnu.org; Wed, 21 Jul 2021 07:54:02 -0400
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532]:38806)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <lennox84@gmail.com>)
 id 1m6AnZ-0003Rq-8C
 for grub-devel@gnu.org; Wed, 21 Jul 2021 07:54:02 -0400
Received: by mail-ed1-x532.google.com with SMTP id ee25so2033529edb.5
 for <grub-devel@gnu.org>; Wed, 21 Jul 2021 04:54:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=po1NaldmNeDpBtslatuITnKR9h3itRXJI6i4sSnzF1c=;
 b=od5G4PnZjGuHWr6umNMPtQOhmajbGJ/kzh6KZV24qWf/iVpKTEayOt4fM6sl4jghJN
 ZqcIbOADZ6B8eMGx+XtK9cntOY5zVfwEUKrCsf5sQsFTE27Qojr+8fCVIQapH2jzvnrH
 r6JLI5GWnmQPJvtwQ+piBkb58AcUHZsY8m0+yQDnmYlgRpe3llEjZlKIAD45E51I9xNy
 0T1frjUJDKlOAxSASBQoQPG6mtrS7Do3p2FedNUp9LBmv9jEw8tqT1nRB2OunxxKBMyJ
 Met28aTZSouiB8t3f6KsPqECRC7LnoSz4uzG92UJ9eew9H/CYxc68WpHkEQPJD370K/2
 lgLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=po1NaldmNeDpBtslatuITnKR9h3itRXJI6i4sSnzF1c=;
 b=RyaAtgsVrRa+I4nK0y7mroQQnKuEri8oXsZW7PaherPnZtDZ4YtGkVdRrzQoZzoDmH
 a14P5o2kF87ayeyhwfHCf0q2ldVDwrP3aIkVPIuVG1HLTemwJ4c8vkJnXOrta7vQsMJe
 O7gH89ADR5UZaH+zOLgEmwTNvyKJwFvW9KMfCPV/9+7Nlclqw4dXW74NKLhU+/sB0c4I
 RXlzqwhf9hdIM87CUXy2AYJMYtbEk7TU5+RzWLmAtg/c2mt/2rnkHDzhJ9BNQoZfcyCR
 f96bRdAb8JNfWc8V8u0nyTtuftwT5a0r8hOHp5hkx6tiCdnCCCApCzu+N3+gnO27QOn4
 Vy1Q==
X-Gm-Message-State: AOAM531BtXyIahdm1+PVlTXze6Cz3USUdclU3SNwUvs2LL2t6ARogXzL
 NWgTndDsNognxVLrj5BGz2l2G11lA8C0O7Eg9EM5ZnL2me0=
X-Google-Smtp-Source: ABdhPJyOmSPPCVsoAqxULKCutdDvzkv3+xyfrDfnHGcAxdsfWq2/sxB3o2Xgl55bmt5DVHL7fWKiyd7EaiTusFyYI5I=
X-Received: by 2002:a05:6402:b8a:: with SMTP id
 cf10mr47738796edb.61.1626868438929; 
 Wed, 21 Jul 2021 04:53:58 -0700 (PDT)
MIME-Version: 1.0
From: Bruno Parisi <lennox84@gmail.com>
Date: Wed, 21 Jul 2021 21:53:48 +1000
Message-ID: <CAMfRhKKPn5ov+M0RBLM2m3WgYjM2=vvady0CtSbfq+-1E0321A@mail.gmail.com>
Subject: Bug 1900233 - Grub fails to boot with tpm.c errors
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="00000000000066165405c7a0d32d"
Received-SPF: pass client-ip=2a00:1450:4864:20::532;
 envelope-from=lennox84@gmail.com; helo=mail-ed1-x532.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 21 Jul 2021 09:18:54 -0400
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
X-List-Received-Date: Wed, 21 Jul 2021 11:54:03 -0000

--00000000000066165405c7a0d32d
Content-Type: text/plain; charset="UTF-8"

Hi all,

Apologies if I'm doing this wrong but I've never had to contact you before.
There is a bug that was logged on RedHat Bugzilla
https://bugzilla.redhat.com/show_bug.cgi?id=1900233

Which a user and myself both have the same issue. I'm running a Lenovo C940
and if I recall he has a C740.
The poster thepiguy did a fair bit of back and forth with the Fedora team
to identify where and how this was happening but deemed it not a Fedora
specific issue as with the right conditions the same issue was present in
Arch.

I wanted to bring this to your attention as I'd like to help solve this
issue if possible as it's a very annoying issue and I don't want to disable
my TPM to work around it (As some have suggested on another post in the
Fedora forum)
https://ask.fedoraproject.org/t/grub-core-error-you-need-to-load-the-kernel-first/14405

Again apologies if I've raised this with you incorrectly and please let me
know if there's anything I can do to assist.

Kind regards,
Bruno

--00000000000066165405c7a0d32d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi all,</div><div><br></div><div>Apologies if I&#39;m=
 doing this wrong but I&#39;ve never had to contact you before.</div><div>T=
here is a bug that was logged on RedHat Bugzilla <a href=3D"https://bugzill=
a.redhat.com/show_bug.cgi?id=3D1900233">https://bugzilla.redhat.com/show_bu=
g.cgi?id=3D1900233</a></div><div><br></div><div>Which a user and myself bot=
h have the same issue. I&#39;m running a Lenovo C940 and if I recall he has=
 a C740.</div><div>The poster thepiguy did a fair bit of back and forth wit=
h the Fedora team to identify where and how this was happening but deemed i=
t not a Fedora specific issue as with the right conditions the same issue w=
as present in Arch.</div><div><br></div><div>I wanted to bring this to your=
 attention as I&#39;d like to help solve this issue if possible as it&#39;s=
 a very annoying issue and I don&#39;t want to disable my TPM to work aroun=
d it (As some have suggested on another post in the Fedora forum) <a href=
=3D"https://ask.fedoraproject.org/t/grub-core-error-you-need-to-load-the-ke=
rnel-first/14405">https://ask.fedoraproject.org/t/grub-core-error-you-need-=
to-load-the-kernel-first/14405</a></div><div><br></div><div>Again apologies=
 if I&#39;ve raised this with you incorrectly and please let me know if the=
re&#39;s anything I can do to assist.</div><div><br></div><div>Kind regards=
,</div><div>Bruno<br></div></div>

--00000000000066165405c7a0d32d--

