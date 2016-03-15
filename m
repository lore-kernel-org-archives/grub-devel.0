Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1afsvU-0003ta-Lv
	for mharc-grub-devel@gnu.org; Tue, 15 Mar 2016 13:38:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58456)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afsvS-0003qJ-Mu
	for grub-devel@gnu.org; Tue, 15 Mar 2016 13:38:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afsvR-00057V-VY
	for grub-devel@gnu.org; Tue, 15 Mar 2016 13:38:34 -0400
Received: from mail-wm0-x232.google.com ([2a00:1450:400c:c09::232]:38612)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1afsvR-00057P-Nw
	for grub-devel@gnu.org; Tue, 15 Mar 2016 13:38:33 -0400
Received: by mail-wm0-x232.google.com with SMTP id l68so37408578wml.1
	for <grub-devel@gnu.org>; Tue, 15 Mar 2016 10:38:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=tYKJQtvvETj10F5RU7HXkMjt64PB0kR8z4pPvtP/HHg=;
	b=KDqTM3Y82miLWAcpMAGH27ZtmLawFlR0G0iOQq8yAwortLj8pbY9jHTIit1Vq4NVBo
	7g2ABzgI1zJplw3bLL1EtTN+wxEeOSwyELp7I9pCkuwp2KTnbh6blMXJ4MA5IPg2l9f6
	4z5pfa6jc0+IlzJ7e1CdjDGhZGPXSCBh7b/nZGlvipQjybwa9MhhvYLOIeRwJLyb5bF+
	xCNiZYtmx0qenhjCQCoQKrzA9taIsZeuDFOBTOlUNlpKnWiUE/6ugysjKnLTbbw4C7o8
	KxlSN+QoabP2Tw3WTInSg+Ak5ro9xnsViyFtvY2tG8hQ452djuv7OYW5HcUbj6KsV4AH
	fOQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=tYKJQtvvETj10F5RU7HXkMjt64PB0kR8z4pPvtP/HHg=;
	b=e27dcsTkyV4ELa0eNK1LPt2PCCppR/cltX83M2wpVjFdd6QZKSOWI06EsWUPrlF/i3
	8Y6vIt5YkP/NVKFXg2ZkBXwfrqyI32hrDTfhrwGutCDEHeWiJceGhxIvbwPKXcXeb0dh
	ZzZI1N9bX/46MEjbgvPB2n0lDUo+5Tm4d+cLasx7EFvb5kq/KjLrhC7/Fckz0zvW7gNP
	vZHhpoGVUL7rfFBRo2KcHPRx/EKUJzi35C78I2zYbYhaeToM4dq0ktVkCAcMmwJPWwTx
	CTMKSuqdVGJ/Q05nj4BqnHAfPqfKpw+rJBeleTuftHRk3Va6HczXDjzODpGrLu14RD6n
	oq7w==
X-Gm-Message-State: AD7BkJI/A8wmGa+EFkJvvLpKtXKA0+wl2gNj2XiRfu/Vc+jKl00+MJvsBy1DA+RKKCBN3RG63KxOV2Em9cxo2w==
MIME-Version: 1.0
X-Received: by 10.194.249.42 with SMTP id yr10mr31524209wjc.12.1458063513003; 
	Tue, 15 Mar 2016 10:38:33 -0700 (PDT)
Received: by 10.28.22.211 with HTTP; Tue, 15 Mar 2016 10:38:32 -0700 (PDT)
In-Reply-To: <20160314151701.GF2619@codeblueprint.co.uk>
References: <20160304200641.GC27106@redhat.com> <56DA9AE8.3010006@gmail.com>
	<20160307190016.GA13163@redhat.com>
	<CAEaD8JOWrxf3pytScdZdzcrF1sLR4Fu1VVKgJd5ct3zDg3V4fw@mail.gmail.com>
	<56DDE5B0.6080002@gmail.com>
	<CAEaD8JPuZq1Qqh43ZxOQa-gsY3fQkd_vpU4N_cDCU4BEBLPbHg@mail.gmail.com>
	<56DDEB3D.4010505@gmail.com> <20160307211958.GF13163@redhat.com>
	<20160307214259.GE27675@codeblueprint.co.uk>
	<CAEaD8JMvDEgq_fOCWPXZVNcyemgt=XUHsH3LGupLykdKk2QN+A@mail.gmail.com>
	<20160314151701.GF2619@codeblueprint.co.uk>
Date: Tue, 15 Mar 2016 10:38:32 -0700
Message-ID: <CAEaD8JODouzNSXqC2Wiq2ngMzaVS==AnAmj5+SCaBAzvf5S69w@mail.gmail.com>
Subject: Re: Bugs and tasks for 2.02[~rc1]
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Matt Fleming <matt@codeblueprint.co.uk>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::232
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GRUB 2 <grub-devel@gnu.org>,
	Colin Watson <cjwatson@debian.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 15 Mar 2016 17:38:35 -0000

Can somebody prepare a patch for this minimally changing current linux.c?

On Mon, Mar 14, 2016 at 8:17 AM, Matt Fleming <matt@codeblueprint.co.uk> wrote:
> On Fri, 11 Mar, at 04:51:52PM, Vladimir 'phcoder' Serbinenko wrote:
>>
>> I'm ok with switching to EFI entry point for EFI platforms if plain 32-bit
>> entry point stays available for platforms like coreboot. Can we agree on
>> this?
>
> Yes, the legacy 32-bit entry points won't be going anywhere. They will
> still be available.



-- 
Regards
Vladimir 'phcoder' Serbinenko

