Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aqHXS-00037R-MO
	for mharc-grub-devel@gnu.org; Wed, 13 Apr 2016 05:56:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58448)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aqHXP-00033J-GO
	for grub-devel@gnu.org; Wed, 13 Apr 2016 05:56:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aqHXO-00059H-5A
	for grub-devel@gnu.org; Wed, 13 Apr 2016 05:56:43 -0400
Received: from mail-oi0-x232.google.com ([2607:f8b0:4003:c06::232]:34112)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aqHXN-00058A-UP
	for grub-devel@gnu.org; Wed, 13 Apr 2016 05:56:42 -0400
Received: by mail-oi0-x232.google.com with SMTP id s79so56984636oie.1
	for <grub-devel@gnu.org>; Wed, 13 Apr 2016 02:56:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=eC603kLLmkf8iL1hAfz3Quobe4YaYG0ONkpNiu6O3GU=;
	b=NcxfCtYPyrlNkxhlmZF+luIXesQelqXC2V+Ff1Lj15xYn3Im9/iAY3w7maunJ96UX2
	DCYs8xWswzil3fql0f0FevoViXd0DdUrvhwzSy3VEcXRjLqfgz0MT7Yn4Gvd9rwbaINA
	mAZf/IlO/wW1ECi6yCeRGc6Jllsnh0v8vo8Y4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=eC603kLLmkf8iL1hAfz3Quobe4YaYG0ONkpNiu6O3GU=;
	b=Wl/dEMvKkz91PcyXXbfF2oEChjeakECsyo+0dI1ULBnUQjHXZ720ex1YT5CHU3zrsr
	6lEF5cuxjRIyyVx6yJZxofgqEg9Z0TiepgPtLkvatmf+ePLD4n8Ri0HQs2aq6b1YTJz5
	94uKe56MfYnSw0QSau9JeefJUM/9/Mm3yX1I6+3lHns4Q5X8+HuRn+iQADV4qI6K1Kxj
	VHh6Gu1+0CSXgpcbtbkXbDyQyso0g65JB/MSFQu7rSt9qNUpCzYSvV7MkVhn5lpqmLvz
	JQo98pnTaYwh72KXH/cuFf7Q9X/ZoyI6vBSoLjtxz34zHq2r2tjwRSqAyFNKNiQMja1E
	dbog==
X-Gm-Message-State: AOPr4FWo3UXBSdJjeQKAphjwkgSI3ThXtBzSihfjuuV+y1tf/zC3ob+/T1nt+x5miJ2Gt1rn/FcGVnyBt6r9A1lp
MIME-Version: 1.0
X-Received: by 10.157.7.226 with SMTP id 89mr3588683oto.182.1460541401068;
	Wed, 13 Apr 2016 02:56:41 -0700 (PDT)
Received: by 10.202.72.2 with HTTP; Wed, 13 Apr 2016 02:56:40 -0700 (PDT)
In-Reply-To: <CADyBb7trxqpwuxiy=S+HzkxyD4=kyLb5vqVobpsH4ywn0Q9_Hw@mail.gmail.com>
References: <1456485211-32695-1-git-send-email-fu.wei@linaro.org>
	<1456485211-32695-5-git-send-email-fu.wei@linaro.org>
	<56D1DC36.1020603@gmail.com>
	<CADyBb7twhey+DdauyMbZS8LieeB8WjdbU=G94zMi8Hc_yjuEUg@mail.gmail.com>
	<CADyBb7uRe=m_LcGpNQNRf9jZa=-yEGRu-kzeR3Apv+xR7soCeQ@mail.gmail.com>
	<56DE854C.9010506@gmail.com>
	<CADyBb7uK9aGuBDCvG_Yv9BJwTx9uvbzxajkv-Hy8BibR3W=J+A@mail.gmail.com>
	<56DFDA8E.3090503@arm.com>
	<CADyBb7ub6bNxi7qSB2xStbk2bS6c0FGsHk9riv-J0EUTxPNmmA@mail.gmail.com>
	<CADyBb7trxqpwuxiy=S+HzkxyD4=kyLb5vqVobpsH4ywn0Q9_Hw@mail.gmail.com>
Date: Wed, 13 Apr 2016 17:56:40 +0800
Message-ID: <CADyBb7tMurihS2JZQeiWrXkRUr3p++Hc5U5i34EgKFZ_knnY5w@mail.gmail.com>
Subject: Re: [Xen-devel] [PATCH v3 4/4] arm64: update the introduction of xen
	boot commands in docs/grub.texi
From: Fu Wei <fu.wei@linaro.org>
To: Julien Grall <julien.grall@arm.com>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>, 
	xen-devel@lists.xensource.com, Ian Campbell <Ian.Campbell@citrix.com>, 
	Vladimir Serbinenko <phcoder@gmail.com>,
	Julien Grall <julien.grall@linaro.org>, 
	Leif Lindholm <leif.lindholm@linaro.org>, 
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Jon Masters <jcm@redhat.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::232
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
X-List-Received-Date: Wed, 13 Apr 2016 09:56:44 -0000

Hi all

On 18 March 2016 at 15:53, Fu Wei <fu.wei@linaro.org> wrote:
> Hi all,
>
> On 9 March 2016 at 16:22, Fu Wei <fu.wei@linaro.org> wrote:
>> Hi Julien,
>>
>> On 9 March 2016 at 15:10, Julien Grall <julien.grall@arm.com> wrote:
>>> Hi,
>>>
>>> On 08/03/2016 23:37, Fu Wei wrote:
>>>>
>>>> On 8 March 2016 at 14:54, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>>>> So speaking of loading additional modules/lack of initrd on ARM, I thinks
>>>> that
>>>> will (only) affect loading XSM.
>>>> For this, I have discussed of that with Julien, I think :
>>>> (1) the first module must be kernel
>>>> (2) the second module must be initrd, if we have initrd
>>>> (3) Start from the 2nd module, XEN will detect that if the module is a XSM
>>>> by
>>>> the XSM binary signature. if we get XSM as the second module, that
>>>> means we have not initrd.
>>>
>>>
>>> We need to update Xen for point (3). Fu Wei, could you send a patch for
>>> this?
>>
>> Yes, I think I can do that.
>
> I have posted the patch for this:
>
> http://lists.xen.org/archives/html/xen-devel/2016-03/msg02430.html

git log ca32012341f3de7d3975407fb963e6028f0d0c8b
commit ca32012341f3de7d3975407fb963e6028f0d0c8b
Author: Fu Wei <fu.wei@linaro.org>
Date:   Wed Apr 6 00:46:36 2016 +0800

    xen/arm64: check XSM Magic from the second unknown module.

    This patch adds a has_xsm_magic helper function for detecting XSM
    from the second unknown module.

    If Xen can't get the kind of module from compatible, we guess the kind of
    these unknowns respectively:
        (1) The first unknown must be kernel.
        (2) Detect the XSM Magic from the 2nd unknown:
            a. If it's XSM, set the kind as XSM, and that also means we
        won't load ramdisk;
        b. if it's not XSM, set the kind as ramdisk.
        So if user want to load ramdisk, it must be the 2nd unknown.
    We also detect the XSM Magic for the following unknowns, then set its kind
    according to the return value of has_xsm_magic.

    By this way, arm64 behavior can be compatible to x86 and can simplify
    multi-arch bootloader such as GRUB.

    Signed-off-by: Fu Wei <fu.wei@linaro.org>
    Acked-by: Daniel De Graaf <dgdegra@tycho.nsa.gov>
    Acked-by: Julien Grall <julien.grall@arm.com>


Since the patch for this has been merged into the staging branch of xen,
Could some one help to review this patch or maybe merge this patchset
into GRUB if that is OK for all of you :-)

>
>>
>>>
>>>> please correct me if I misunderstand it
>>>
>>>
>>> I'm fine with this plan, it matches the x86 behavior.
>>>
>>
>> Great thanks for your review :-)
>>
>>
>>> Cheers,
>>>
>>> --
>>> Julien Grall
>>
>>
>>
>> --
>> Best regards,
>>
>> Fu Wei
>> Software Engineer
>> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
>> Ph: +86 21 61221326(direct)
>> Ph: +86 186 2020 4684 (mobile)
>> Room 1512, Regus One Corporate Avenue,Level 15,
>> One Corporate Avenue,222 Hubin Road,Huangpu District,
>> Shanghai,China 200021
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

