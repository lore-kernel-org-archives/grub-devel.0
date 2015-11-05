Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZuH7j-0007px-VO
	for mharc-grub-devel@gnu.org; Thu, 05 Nov 2015 04:46:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37720)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZuH7i-0007nl-5q
	for grub-devel@gnu.org; Thu, 05 Nov 2015 04:46:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZuH7h-0002k0-0Q
	for grub-devel@gnu.org; Thu, 05 Nov 2015 04:46:26 -0500
Received: from mail-ob0-x229.google.com ([2607:f8b0:4003:c01::229]:33586)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZuH7g-0002j6-I2
	for grub-devel@gnu.org; Thu, 05 Nov 2015 04:46:24 -0500
Received: by obbww6 with SMTP id ww6so35470140obb.0
	for <grub-devel@gnu.org>; Thu, 05 Nov 2015 01:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linaro_org.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=clqv5BdYgxmUyF64WjSYIcBqG2ifOtLVRgwPDvAoa5M=;
	b=iz43vUf7lDAGIN6jZ8w2/KfqHfGo5tGDEv9lIfXn7kjBkQxc26zB5BLxplmHyQYr3z
	NPxhoVOofPdDc5ZW1Mj5ikcHhfwVqm4Vm3hlv28nLiqvQ1Zs+UPiSDt5V3N8yXBqhk0k
	DubbH/yCGEMnPjf+fQ8QdLxeER1g+Elo08reA77ANAhAyiiDRqGiRww+G/VIeHX1trLY
	1ba7hUyEmifAWqjz8JzV8gASdhuGpKs6s95xzEN/B3UM9f5BAlevSikEy7brJ4Vu9CrG
	KTfobUPICzhpGPNG3fnKh4LIEOlBB1upPW7czV3/0of3LL8fenuZ2aZA4JWD1DFcShGr
	QaJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=clqv5BdYgxmUyF64WjSYIcBqG2ifOtLVRgwPDvAoa5M=;
	b=ZfB+7zgD4lT7B7XtKaIqbTpEa8/5eBxzfMlfp1OmvbprP6N9M1THxdXc3jQH9opaXF
	44Yp9ClkuLLmPHgIeDlCbd4X1rMOisErle9MtYpnSms33ad9pgRJp09XYxlCIv5E9qG4
	gggRVU489ielNbG1In8vvFcEo2iH4PRpQWna/EZGZ4O/ghqPssSJqzZR/JrdtwpP1Jgw
	DmiyBeCV57qdbyEk+Ba7wo1wdzNYho2567QC76+WjzIMbplXGLotKJxTER0BbXG6Hi64
	8us8pDPfZLLxJqL88ZnS3XYrgrRBWTV4K4j2IV6QtmUKUDq9YWeP99B/VSWcBHiWhUqu
	Ax/A==
X-Gm-Message-State: ALoCoQkq/H1tP00XLentRssJI5QgCSHNL/cxJ8o5FWcXfarqliA7+pDerxHydSo6BsoiMun4HKz+
MIME-Version: 1.0
X-Received: by 10.182.117.233 with SMTP id kh9mr3788007obb.44.1446716784165;
	Thu, 05 Nov 2015 01:46:24 -0800 (PST)
Received: by 10.202.209.84 with HTTP; Thu, 5 Nov 2015 01:46:24 -0800 (PST)
In-Reply-To: <1446564133.16178.16.camel@citrix.com>
References: <=fu.wei@linaro.org>
	<1437628583-23667-1-git-send-email-fu.wei@linaro.org>
	<1437628583-23667-3-git-send-email-fu.wei@linaro.org>
	<56322CCE.905@gmail.com>
	<CADyBb7tuwzf=1HHXsx6XoYFLK8_b40hsO3mApKBynNEEc8_ZTg@mail.gmail.com>
	<CADyBb7sG01uhV0n_GK5z0Ae9bRZXPReMPz+e3pJyr_xXX+8AkQ@mail.gmail.com>
	<1446564133.16178.16.camel@citrix.com>
Date: Thu, 5 Nov 2015 17:46:24 +0800
Message-ID: <CADyBb7vBtVMt-5K7ijXYp5czV9nv7x5q6QNy2Dw+e5P9RXjvCg@mail.gmail.com>
Subject: Re: [PATCH v3 2/4] arm64: Add xen_boot module file
From: Fu Wei <fu.wei@linaro.org>
To: Ian Campbell <ian.campbell@citrix.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::229
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com,
	Stefano Stabellini <stefano.stabellini@eu.citrix.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>,
	=?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>, Leif Lindholm <leif.lindholm@linaro.org>,
	Ryan Harkin <ryan.harkin@linaro.org>,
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
X-List-Received-Date: Thu, 05 Nov 2015 09:46:27 -0000

Hi Ian,

On 3 November 2015 at 23:22, Ian Campbell <ian.campbell@citrix.com> wrote:
> On Tue, 2015-11-03 at 22:57 +0800, Fu Wei wrote:
>> Hi Vladimir,
>>
>> After discussing with Ian Campbell,   Since we already can load all
>> the necessary binaries for Xen boot on arm64 for now,  we don't really
>> need "xen_module" command now.
>> But maybe someday , xen need a new type of binary in boot time, then
>> we still need this support.
>
> You mean support for "--type" passed to the xen_module command, right? I
> thought the xen_module stuff had been applied. Or am I misunderstanding
> which bits have been applied?

Actually, I mean: xen-module command is for "--type" support. If we
don't need "--type" now, we can delete  xen-module code(which has been
deleted by Vladimir from my patch, so now, the upstream grub has not
--type support).
Vladimir has applied most of my patch, except xen-module command code.

>
>> So I will submit  a   "xen_module" command patch soon, in case we need
>> it.
>
> Just to clarify, my suggestion was to repost the bits which were omitted
> from the prior patches just so that they are available in the ML archives
> etc should anyone ever want to resurrect them in the future.

yes, that is what I am gonna do.

>
> Ian.
>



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

