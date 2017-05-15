Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dAOSL-00076f-Me
	for mharc-grub-devel@gnu.org; Mon, 15 May 2017 18:27:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35038)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1dAOSJ-00074T-0u
	for grub-devel@gnu.org; Mon, 15 May 2017 18:27:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1dAOSH-0005sr-Qv
	for grub-devel@gnu.org; Mon, 15 May 2017 18:27:07 -0400
Received: from mail-io0-x22d.google.com ([2607:f8b0:4001:c06::22d]:36474)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <fu.wei@linaro.org>) id 1dAOSH-0005sV-LG
	for grub-devel@gnu.org; Mon, 15 May 2017 18:27:05 -0400
Received: by mail-io0-x22d.google.com with SMTP id o12so83081654iod.3
	for <grub-devel@gnu.org>; Mon, 15 May 2017 15:27:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=OOmuiwK+rjnAgEPfRrJsFc+9+mZuGvpFeQ2VIH1DS8I=;
	b=U4VDx3EYjSa5/TGxh7OMHsUbqrSzlFByAVtWiqNQId3ePQjXlyNdqMhN0Sp6VIuOxp
	y4IYyX0UuhGv/p0AVXLSr8gIio3VTnnrO9qkm8+1KtLd0C9WAk0VHSVmnZgnlJXZE8QZ
	O6bR1EMBIOrPi1unExrQdR3C/tlzVu8GTdzQ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=OOmuiwK+rjnAgEPfRrJsFc+9+mZuGvpFeQ2VIH1DS8I=;
	b=EThlKSuGnhknQG3PoJALkwly/hhwPuhyqEMe4cPp33sanBRIa7hqu9cz8qeik+vYhu
	7NNP5t18KWRoE2V1jQXt/puDclfn613iYxdGg4Cy/t0tb+p8I1npn//7PlJ2hltE+cJQ
	eIuAYwUjiV+SQpfyFzIdzDVCAvufUiC86E94/9hp0FPerj0fRfzDBCVrBhAUUDBITSkX
	jm82h5Kt4Ooe11LPtK9n9VA681McplJA76j4SMGwHAZoEN50qu+Xos9c04HZ6w5vLph4
	+5zy1MnLfx0tmiLUJfCyPk/bfjQKIkS3lby5xDGqjKfUdx+3GzYc5Cf6DjmJDL8qQJUI
	AxjA==
X-Gm-Message-State: AODbwcDD6MxUA8sQvmh2iSec/AH5F5mlbp+bBJZuNalgemLzalMZ2WbD
	vSQaoLsRAevVy/4yol+e4C/k/TkQwBA1
X-Received: by 10.107.15.19 with SMTP id x19mr8051109ioi.214.1494887224690;
	Mon, 15 May 2017 15:27:04 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.79.171.72 with HTTP; Mon, 15 May 2017 15:27:04 -0700 (PDT)
In-Reply-To: <20170515134655.GA27088@router-fw-old.local.net-space.pl>
References: <20170514074347.18787-1-fu.wei@linaro.org>
	<20170515133834.GA26883@router-fw-old.local.net-space.pl>
	<5dc7212b-a1e6-b10d-8691-e97d31a113fe@arm.com>
	<20170515134655.GA27088@router-fw-old.local.net-space.pl>
From: Fu Wei <fu.wei@linaro.org>
Date: Tue, 16 May 2017 06:27:04 +0800
Message-ID: <CADyBb7tG6ApQR+0YBAojdkpHC35H1fmK-3f9kSNo92wAAxtd-g@mail.gmail.com>
Subject: Re: [PATCH v8 0/3] arm64, xen: add xen_boot support into grub-mkconfig
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Julien Grall <julien.grall@arm.com>,
	The development of GNU GRUB <grub-devel@gnu.org>, arvidjaar@gmail.com, 
	Vladimir Serbinenko <phcoder@gmail.com>,
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>, 
	ian.campbell@docker.com, xen-devel@lists.xensource.com, 
	Jon Masters <jcm@redhat.com>, Leif Lindholm <leif.lindholm@linaro.org>, 
	Stefano Stabellini <sstabellini@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::22d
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
X-List-Received-Date: Mon, 15 May 2017 22:27:08 -0000

Hi Daniel,

On 15 May 2017 at 21:46, Daniel Kiper <dkiper@net-space.pl> wrote:
> Hi Julien,
>
> On Mon, May 15, 2017 at 02:43:28PM +0100, Julien Grall wrote:
>> Hi Daniel,
>>
>> On 15/05/17 14:38, Daniel Kiper wrote:
>> >On Sun, May 14, 2017 at 03:43:44PM +0800, fu.wei@linaro.org wrote:
>> >>From: Fu Wei <fu.wei@linaro.org>
>> >>
>> >>This patchset add xen_boot support into grub-mkconfig for
>> >>generating xen boot entrances automatically
>> >>
>> >>Also update the docs/grub.texi for new xen_boot commands.
>> >
>> >LGTM, if there are no objections I will commit it at the end
>> >of this week or the beginning of next one.
>>
>> Thank you!
>>
>> Can you also please commit patch [1] which has been sitting on the grub
>> ML for more than a year? This is preventing to boot Xen ARM with GRUB.
>>
>> Cheers,
>>
>> [1] https://lists.gnu.org/archive/html/grub-devel/2016-02/msg00205.html
>
> Will do with this patch series.
>

Great thanks ! :-)


> Daniel



-- 
Best regards,

Fu Wei
Software Engineer
Red Hat

