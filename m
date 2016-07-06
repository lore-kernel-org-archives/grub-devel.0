Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bKr5P-0005Ft-Qk
	for mharc-grub-devel@gnu.org; Wed, 06 Jul 2016 13:58:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55223)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1bKr5N-0005Fi-DG
	for grub-devel@gnu.org; Wed, 06 Jul 2016 13:58:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1bKr5L-0007Fa-95
	for grub-devel@gnu.org; Wed, 06 Jul 2016 13:58:08 -0400
Received: from mail-oi0-x234.google.com ([2607:f8b0:4003:c06::234]:34620)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1bKr5K-0007FI-NG
	for grub-devel@gnu.org; Wed, 06 Jul 2016 13:58:07 -0400
Received: by mail-oi0-x234.google.com with SMTP id s66so281031589oif.1
	for <grub-devel@gnu.org>; Wed, 06 Jul 2016 10:58:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=pEog+UG0T2ePBLP3N+v5C+cDE1H/cfKXylVXgi6xKDA=;
	b=kWYWTms7ias9SZgkkYwT0RVXo3kd5cpBbB8sWxMdTQ00yX4cd33uvvBwafYdcP2e4r
	+Oy5rZThxd57xzEzBxQqvde2VAOjvCw4gWjN3XfXzh85Dk9OoYDTlse7uPcqSgodmC7+
	9V4lI7MlvVkAaJYpySRxMFoE30VYmRLsLRfgU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=pEog+UG0T2ePBLP3N+v5C+cDE1H/cfKXylVXgi6xKDA=;
	b=IHKYB6RSWsiY3Iyjg4uGveMbICpLXmhxAamVSBf4F2jF99Ht55HjI9VqDVhfqdxGNW
	r2/XE53MA4b4JdBy4TTn72AYb+gvF61SxT26wKWZyFnDG5qEirLeXE25cWAUXZBULdP/
	mNjMgE/yw39pRaTo8ojAigRykNyxIO7APurWgYuz4mTYCtHmfx4I8Y7FtBsHtwQgFVky
	Wkrgr2xMP2XPatZZ4+rSTZXK6Wn08Kc2eNE+fW8H3yWqkTppHYdJj41GgxQ6e/Uo9SPz
	gkLemvs58EwKSrilSeovnxBCnoK61SqrHWX6+Rb4NhIhdiiHdYqTW7WrVwJqkqB0eP3a
	Zrfg==
X-Gm-Message-State: ALyK8tLAY+Vyp3Dwsini+l1VSBnZ+ZIaTYQVQ1z3kO1gHp4UQCe7LOiR3WOyR0IN7GjyU510PGhrMIPDQR/KAquQ
X-Received: by 10.157.16.10 with SMTP id h10mr14688273ote.91.1467827886145;
	Wed, 06 Jul 2016 10:58:06 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.202.212.5 with HTTP; Wed, 6 Jul 2016 10:58:05 -0700 (PDT)
In-Reply-To: <577B9078.5060504@arm.com>
References: <1462889006-23671-1-git-send-email-fu.wei@linaro.org>
	<577B9078.5060504@arm.com>
From: Fu Wei <fu.wei@linaro.org>
Date: Thu, 7 Jul 2016 01:58:05 +0800
Message-ID: <CADyBb7siapLHoW8v46s1Gv5N=s6b=-41o9ppQLMz7Yd-moRCGA@mail.gmail.com>
Subject: Re: [Xen-devel] [PATCH v4 0/4] arm64,
	xen: add xen_boot support into grup-mkconfig
To: Julien Grall <julien.grall@arm.com>
Cc: grub-devel@gnu.org, arvidjaar@gmail.com, 
	Vladimir Serbinenko <phcoder@gmail.com>, xen-devel@lists.xensource.com, 
	Stefano Stabellini <sstabellini@kernel.org>,
	Jon Masters <jcm@redhat.com>, julien.grall@linaro.org, 
	Leif Lindholm <leif.lindholm@linaro.org>, linaro-uefi@lists.linaro.org, 
	Steve Capper <Steve.Capper@arm.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::234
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
X-List-Received-Date: Wed, 06 Jul 2016 17:58:10 -0000

Hi Julien,

On 5 July 2016 at 18:48, Julien Grall <julien.grall@arm.com> wrote:
> Hi Fu Wei,
>
> What is the status of this series? IIRC the comments on this version were
> minor.

Sorry, I missed the suggestion of docs, I have rebased them to latest
upstream grub and posted v5 just now.

Thanks for reminding me

>
> Regards,
>
>
> On 10/05/16 15:03, fu.wei@linaro.org wrote:
>>
>> From: Fu Wei <fu.wei@linaro.org>
>>
>> This patchset add xen_boot support into grup-mkconfig for
>> generating xen boot entrances automatically
>>
>> Also update the docs/grub.texi for new xen_boot commands.
>>
>> This patchset has been tested on Foudation model with a bug fix:
>> http://lists.gnu.org/archive/html/grub-devel/2016-02/msg00205.html
>>
>> ChangeLog:
>> v4: http://lists.gnu.org/archive/html/grub-devel/2016-05/
>>      according to the XSM loading mechanism of Xen(upstreamed),
>>      update the introduction of xen_module commands in docs/grub.texi
>>
>> v3: http://lists.gnu.org/archive/html/grub-devel/2016-02/msg00314.html
>>      reorder the patches
>>      update the introduction of xen_module commands in docs/grub.texi
>>
>> v2: http://lists.gnu.org/archive/html/grub-devel/2016-02/msg00282.html
>>      add "--nounzip" option support in xen_module
>>      use "feature_xen_boot" instead of "grub_xen_boot"
>>      update the introduction of xen boot commands in docs/grub.texi
>>
>> v1 :first upstream patchset:
>>      http://lists.gnu.org/archive/html/grub-devel/2016-02/msg00264.html
>>
>> Fu Wei (4):
>>    i386,xen: Add xen_hypervisor and xen_module aliases for i386
>>    arm64: add "--nounzip" option support in xen_module command
>>    * util/grub.d/20_linux_xen.in: Add xen_boot command support
>>    arm64: update the introduction of xen boot commands in docs/grub.texi
>>
>>   docs/grub.texi                    | 33 ++++++++++-----------------------
>>   grub-core/loader/arm64/xen_boot.c | 17 +++++++++++++++++
>>   grub-core/loader/i386/xen.c       |  7 +++++++
>>   grub-core/normal/main.c           |  2 +-
>>   util/grub.d/20_linux_xen.in       | 13 ++++++++++---
>>   5 files changed, 45 insertions(+), 27 deletions(-)
>>
>
> --
> Julien Grall



-- 
Best regards,

Fu Wei
Software Engineer
Red Hat

