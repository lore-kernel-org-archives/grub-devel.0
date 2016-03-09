Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1adZNl-0003et-Bf
	for mharc-grub-devel@gnu.org; Wed, 09 Mar 2016 03:22:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32851)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1adZNi-0003co-5c
	for grub-devel@gnu.org; Wed, 09 Mar 2016 03:22:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1adZNh-0004Y7-9c
	for grub-devel@gnu.org; Wed, 09 Mar 2016 03:22:10 -0500
Received: from mail-ob0-x230.google.com ([2607:f8b0:4003:c01::230]:34726)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1adZNh-0004Xy-2Z
	for grub-devel@gnu.org; Wed, 09 Mar 2016 03:22:09 -0500
Received: by mail-ob0-x230.google.com with SMTP id ts10so39645302obc.1
	for <grub-devel@gnu.org>; Wed, 09 Mar 2016 00:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=rfMrHPKARt7Wf/hrBE6pBWUUgjjYQVRmO5pIWcNDsfY=;
	b=NP2M+xPzEqYZJ+eH3IoOj1BfrcgCeFYVckXoL3tOpsFp2H2AL/cBjK12cVPvt15Kn6
	dObtOxKNG8kttNrEVGJX0phN92V26TVWSN1b7lt7EHs+dA82pgMFEY3+A4X/oPf3iZoW
	Mp9iG9wJAaaF2pdddhnxI+pwqCVdEqgasWfog=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=rfMrHPKARt7Wf/hrBE6pBWUUgjjYQVRmO5pIWcNDsfY=;
	b=ZN99MSYeHnhgVntL+YMPg+3BJ/IE3hiK80kcKItYk23EIbftpCVnIcrN5qP7bZoJlN
	K0D/xgKdaNEoOv4BPuorWHW7jrHd9C4zko+Kf2OoKzW1owOD0MPrdPBUPlmfX0/ukpkY
	39c2szsvU3A/5rleOVF6c9jr6O/7jo/Mk5ytDHu+/8wJGrsMb83exG/Oxypqm0JYfPPI
	0kvUn70xDbSuBdQ5D6R6D/DCAcF/Hm/cNgvKK6YcfaYTSO/K8O1cPqiR0fhsAABxe7yR
	AbDXPMMa8w/dnJ35vhvpEN4Mnp/3hoRXX0GLFevCk1inmd1vjKyrAEWRwUGwSJ8mvqwL
	Tjcg==
X-Gm-Message-State: AD7BkJIuvdAJ5OnAHd9nNeh+VgcjmXSyEYtcy1D1E1IGlWnAihJJ1qnekjYjnstHkXMDH1gxUWaNLEwUXi5+FOTu
MIME-Version: 1.0
X-Received: by 10.182.221.228 with SMTP id qh4mr6319267obc.35.1457511728511;
	Wed, 09 Mar 2016 00:22:08 -0800 (PST)
Received: by 10.202.172.77 with HTTP; Wed, 9 Mar 2016 00:22:08 -0800 (PST)
In-Reply-To: <56DFDA8E.3090503@arm.com>
References: <1456485211-32695-1-git-send-email-fu.wei@linaro.org>
	<1456485211-32695-5-git-send-email-fu.wei@linaro.org>
	<56D1DC36.1020603@gmail.com>
	<CADyBb7twhey+DdauyMbZS8LieeB8WjdbU=G94zMi8Hc_yjuEUg@mail.gmail.com>
	<CADyBb7uRe=m_LcGpNQNRf9jZa=-yEGRu-kzeR3Apv+xR7soCeQ@mail.gmail.com>
	<56DE854C.9010506@gmail.com>
	<CADyBb7uK9aGuBDCvG_Yv9BJwTx9uvbzxajkv-Hy8BibR3W=J+A@mail.gmail.com>
	<56DFDA8E.3090503@arm.com>
Date: Wed, 9 Mar 2016 15:22:08 +0700
Message-ID: <CADyBb7ub6bNxi7qSB2xStbk2bS6c0FGsHk9riv-J0EUTxPNmmA@mail.gmail.com>
Subject: Re: [Xen-devel] [PATCH v3 4/4] arm64: update the introduction of xen
	boot commands in docs/grub.texi
From: Fu Wei <fu.wei@linaro.org>
To: Julien Grall <julien.grall@arm.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c01::230
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com, Ian Campbell <Ian.Campbell@citrix.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	Julien Grall <julien.grall@linaro.org>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Jon Masters <jcm@redhat.com>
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
X-List-Received-Date: Wed, 09 Mar 2016 08:22:11 -0000

Hi Julien,

On 9 March 2016 at 15:10, Julien Grall <julien.grall@arm.com> wrote:
> Hi,
>
> On 08/03/2016 23:37, Fu Wei wrote:
>>
>> On 8 March 2016 at 14:54, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>> So speaking of loading additional modules/lack of initrd on ARM, I thinks
>> that
>> will (only) affect loading XSM.
>> For this, I have discussed of that with Julien, I think :
>> (1) the first module must be kernel
>> (2) the second module must be initrd, if we have initrd
>> (3) Start from the 2nd module, XEN will detect that if the module is a XSM
>> by
>> the XSM binary signature. if we get XSM as the second module, that
>> means we have not initrd.
>
>
> We need to update Xen for point (3). Fu Wei, could you send a patch for
> this?

Yes, I think I can do that.

>
>> please correct me if I misunderstand it
>
>
> I'm fine with this plan, it matches the x86 behavior.
>

Great thanks for your review :-)


> Cheers,
>
> --
> Julien Grall



-- 
Best regards,

Fu Wei
Software Engineer
Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
Ph: +86 21 61221326(direct)
Ph: +86 186 2020 4684 (mobile)
Room 1512, Regus One Corporate Avenue,Level 15,
One Corporate Avenue,222 Hubin Road,Huangpu District,
Shanghai,China 200021

