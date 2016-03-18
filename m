Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agpE8-00006P-Ga
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2016 03:53:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54572)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1agpE6-00005r-Lv
	for grub-devel@gnu.org; Fri, 18 Mar 2016 03:53:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1agpE5-0007Rq-G1
	for grub-devel@gnu.org; Fri, 18 Mar 2016 03:53:42 -0400
Received: from mail-oi0-x22d.google.com ([2607:f8b0:4003:c06::22d]:34950)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1agpE5-0007Rf-7p
	for grub-devel@gnu.org; Fri, 18 Mar 2016 03:53:41 -0400
Received: by mail-oi0-x22d.google.com with SMTP id w20so26552733oia.2
	for <grub-devel@gnu.org>; Fri, 18 Mar 2016 00:53:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=3NJa+ywnL7/nQuVcyrqZ1l/hTFL6f1DMVTZnnPGoKoA=;
	b=FX6chArTFc7C4TC1QhCueMqzKcESP9KZFFT0bFRDRD5X2AQPSzEOg3bbk8aWt3vg42
	/fF4BuIZ11OzmBgnhQ/uAvveLAkZl7K93UdHhKbTymgy9mOIbdEci/yAOIO+xzpehmPm
	DtLhG+NOAhNRY5ZZxb+iJ/Be2ioC+bMw6wGIY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=3NJa+ywnL7/nQuVcyrqZ1l/hTFL6f1DMVTZnnPGoKoA=;
	b=l+8lfDAGEVnUowpKPT5bejBiINsz3GKWFD/y9iObkoRADH1wyoEdkAiQz7RAs0UDpS
	KfEQGjO65G2Y/y0SH6ODswdNa/DN6GPGEkdonswDUc++TRCRkM+7+LEnyJDShudZWqNF
	I5ugSaDLH66rd2mc5OZtEOwLXWEliqg+nv66dO5Hasx2X2Re9MTbmncywNPnUkTsSfNP
	T+/6eewuoPtx8ToDElRlq7JW3dpbqYoFOBagduzYqn/U9htg1Bu9MaTGvZZlx/3VjxST
	CB/0sAuixT2a8YkKTZzS1GMwFR8A6vRqDXTLqU1P5tSJIXwAyc84vj3lDkY8z7mlm0RE
	z7iw==
X-Gm-Message-State: AD7BkJJvw9WT/LQEY0iPDeNQ5zkM+n3YhYyp520Mn0j9h7TdHYsppXTl3TpZhzqV9CFUmDrZjs0EKcysP7/uyJvf
MIME-Version: 1.0
X-Received: by 10.202.202.143 with SMTP id a137mr8698808oig.28.1458287620209; 
	Fri, 18 Mar 2016 00:53:40 -0700 (PDT)
Received: by 10.202.172.77 with HTTP; Fri, 18 Mar 2016 00:53:40 -0700 (PDT)
In-Reply-To: <CADyBb7ub6bNxi7qSB2xStbk2bS6c0FGsHk9riv-J0EUTxPNmmA@mail.gmail.com>
References: <1456485211-32695-1-git-send-email-fu.wei@linaro.org>
	<1456485211-32695-5-git-send-email-fu.wei@linaro.org>
	<56D1DC36.1020603@gmail.com>
	<CADyBb7twhey+DdauyMbZS8LieeB8WjdbU=G94zMi8Hc_yjuEUg@mail.gmail.com>
	<CADyBb7uRe=m_LcGpNQNRf9jZa=-yEGRu-kzeR3Apv+xR7soCeQ@mail.gmail.com>
	<56DE854C.9010506@gmail.com>
	<CADyBb7uK9aGuBDCvG_Yv9BJwTx9uvbzxajkv-Hy8BibR3W=J+A@mail.gmail.com>
	<56DFDA8E.3090503@arm.com>
	<CADyBb7ub6bNxi7qSB2xStbk2bS6c0FGsHk9riv-J0EUTxPNmmA@mail.gmail.com>
Date: Fri, 18 Mar 2016 15:53:40 +0800
Message-ID: <CADyBb7trxqpwuxiy=S+HzkxyD4=kyLb5vqVobpsH4ywn0Q9_Hw@mail.gmail.com>
Subject: Re: [Xen-devel] [PATCH v3 4/4] arm64: update the introduction of xen
	boot commands in docs/grub.texi
From: Fu Wei <fu.wei@linaro.org>
To: Julien Grall <julien.grall@arm.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::22d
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
X-List-Received-Date: Fri, 18 Mar 2016 07:53:43 -0000

Hi all,

On 9 March 2016 at 16:22, Fu Wei <fu.wei@linaro.org> wrote:
> Hi Julien,
>
> On 9 March 2016 at 15:10, Julien Grall <julien.grall@arm.com> wrote:
>> Hi,
>>
>> On 08/03/2016 23:37, Fu Wei wrote:
>>>
>>> On 8 March 2016 at 14:54, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>>> So speaking of loading additional modules/lack of initrd on ARM, I thinks
>>> that
>>> will (only) affect loading XSM.
>>> For this, I have discussed of that with Julien, I think :
>>> (1) the first module must be kernel
>>> (2) the second module must be initrd, if we have initrd
>>> (3) Start from the 2nd module, XEN will detect that if the module is a XSM
>>> by
>>> the XSM binary signature. if we get XSM as the second module, that
>>> means we have not initrd.
>>
>>
>> We need to update Xen for point (3). Fu Wei, could you send a patch for
>> this?
>
> Yes, I think I can do that.

I have posted the patch for this:

http://lists.xen.org/archives/html/xen-devel/2016-03/msg02430.html

>
>>
>>> please correct me if I misunderstand it
>>
>>
>> I'm fine with this plan, it matches the x86 behavior.
>>
>
> Great thanks for your review :-)
>
>
>> Cheers,
>>
>> --
>> Julien Grall
>
>
>
> --
> Best regards,
>
> Fu Wei
> Software Engineer
> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> Ph: +86 21 61221326(direct)
> Ph: +86 186 2020 4684 (mobile)
> Room 1512, Regus One Corporate Avenue,Level 15,
> One Corporate Avenue,222 Hubin Road,Huangpu District,
> Shanghai,China 200021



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

