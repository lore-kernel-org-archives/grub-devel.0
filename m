Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cVpzT-0006zk-KU
	for mharc-grub-devel@gnu.org; Mon, 23 Jan 2017 20:33:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34585)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cVpzR-0006zb-Jg
	for grub-devel@gnu.org; Mon, 23 Jan 2017 20:33:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthew.garrett@coreos.com>) id 1cVpzQ-0007L1-Ka
	for grub-devel@gnu.org; Mon, 23 Jan 2017 20:33:41 -0500
Received: from mail-ua0-x22b.google.com ([2607:f8b0:400c:c08::22b]:35230)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthew.garrett@coreos.com>)
	id 1cVpzQ-0007Kt-FE
	for grub-devel@gnu.org; Mon, 23 Jan 2017 20:33:40 -0500
Received: by mail-ua0-x22b.google.com with SMTP id y9so124304094uae.2
	for <grub-devel@gnu.org>; Mon, 23 Jan 2017 17:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=coreos.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=ibMpUPcj06y9lDsJrGCvLU7+qFF5l/RGlz6XX6E9/S0=;
	b=ZzpiM/8PcuaA4xSKJ+hcJummJ/3SO9XLBHb2xIh64yxJuAEEdeH3UAyjOAffRnqfyV
	pNvvYaIgAcfRFyymhKpviVrfKSwV/S3V8GQzDyDqokp9xb+zvw+zZcVNwzVI3qNjptAb
	/mzFTSd6Ff7I+ZF55eg496P5DUjlWwwOVQSME=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=ibMpUPcj06y9lDsJrGCvLU7+qFF5l/RGlz6XX6E9/S0=;
	b=UA8swEKPqAITZ3o5133VuCAh2r1IkHEDzoT4f27nbfmEpNbmvnub4/WTRu3wvvdPMs
	O2q57uysxQr3GET8l6kJkPv4wS6Thaa7fN1wfEGpPjKXUYbeHyl32jxRtJ29U2XP25rQ
	uh+Ijy90bykBh9se3NuMsI/E9oNT0iSdEN8BJn3+FKhCiriYwlSh/AejYZ1ydU8Gut94
	Zef1eQOAoHHojXIAPbNNswj6GMh6KPfM4Du5sHZ/MJ8UZgMZhbLb84SEXbQ3/DPVqapF
	2LX/I1o0ezmCNzq3NOtGIfD4Wdg0qptVGk3XxZQQaqLXeijX24wUj4SBNHkUTpmx+c9h
	qIBw==
X-Gm-Message-State: AIkVDXJyGd605NvSj0mzNHybXVCnHfldTCceHK9R3LZQwvriUoaxfmrAdP6xqzXP1L32Ldzfn9VHsMM1IaKsO3l1
X-Received: by 10.159.34.53 with SMTP id 50mr13746761uad.178.1485221618152;
	Mon, 23 Jan 2017 17:33:38 -0800 (PST)
MIME-Version: 1.0
Received: by 10.103.148.26 with HTTP; Mon, 23 Jan 2017 17:33:37 -0800 (PST)
In-Reply-To: <CAEaD8JOvBOos-tQWjF8XBuQnyA2O3rXdRfdT2QDYdwR4L+H-rw@mail.gmail.com>
References: <20170124003828.24762-1-mjg59@coreos.com>
	<CAEaD8JOvBOos-tQWjF8XBuQnyA2O3rXdRfdT2QDYdwR4L+H-rw@mail.gmail.com>
From: Matthew Garrett <mjg59@coreos.com>
Date: Mon, 23 Jan 2017 17:33:37 -0800
Message-ID: <CAPeXnHt2Pa8u-e4FG+RnCAZvpyfsGjMMj9brpt=5qAGzwTff6w@mail.gmail.com>
Subject: Re: Support for TPM measurements on UEFI systems
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::22b
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 24 Jan 2017 01:33:42 -0000

On Mon, Jan 23, 2017 at 5:29 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> For policy reasons we can't put any TPM code into GNU project. Can we use
> verifiers framework for this rather than custom hooks? This would allow y=
our
> code to be a single module that can be put into a separate repo rather th=
an
> a complex patch set. Verifiers framework is in separate branch verifiers.=
 I
> didn't look into details of patches. This has to be postponed after relea=
se

From https://www.gnu.org/philosophy/can-you-trust.html

"Therefore, we conclude that the =E2=80=9CTrusted Platform Modules=E2=80=9D=
 available
for PCs are not dangerous, and there is no reason not to include one
in a computer or support it in system software."

There's no problem including TPM support in GNU projects.

