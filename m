Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJpuO-0007Wz-DC
	for mharc-grub-devel@gnu.org; Fri, 18 Jul 2008 09:22:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJpuM-0007WN-Tn
	for grub-devel@gnu.org; Fri, 18 Jul 2008 09:22:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJpuK-0007Uh-5y
	for grub-devel@gnu.org; Fri, 18 Jul 2008 09:22:01 -0400
Received: from [199.232.76.173] (port=52109 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJpuJ-0007UX-Vf
	for grub-devel@gnu.org; Fri, 18 Jul 2008 09:22:00 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:50772)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KJpuJ-0006MS-Hc
	for grub-devel@gnu.org; Fri, 18 Jul 2008 09:21:59 -0400
Received: by ti-out-0910.google.com with SMTP id u5so269823tia.10
	for <grub-devel@gnu.org>; Fri, 18 Jul 2008 06:21:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=dkdSB88hwkKkFAbSznaqBHqsVs2vMrf1QgOF/9aIaFE=;
	b=dyPtbBQ7K9/MIy+dIWPLKAp2WXgmGOTFlvuAeFb4rmTUnHgfYNhY7iDJ2aFGcekB/Q
	xXaBQ/EHhPqFqmBgXNg4f8D9z5GfB3CafXMq1jA36gYDbCtIkdSS13nTimALAGiFB14G
	+dEWtZJQI1R7vpNxmXg68dsRJ5i/LmRa0uyuQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=YJkuMpNgmPOc0eNZfsbDUmx3jRTxASMksRWcWa75I6+72xM5APwY3Ta/hMGLTV2SZN
	8XjcjDq2hUYzNT0pgYSvxKD8l+IruZFctziVzJLwisbw9phY4wmRc4dFeOxp+uEysjH2
	Jok8Cb1YiuYkm4rAWHdz79kD3p/cu057TaE3A=
Received: by 10.110.69.5 with SMTP id r5mr152290tia.17.1216387317853;
	Fri, 18 Jul 2008 06:21:57 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 18 Jul 2008 06:21:57 -0700 (PDT)
Message-ID: <ca0f59980807180621t22a85a52pcdc71c019db14c3f@mail.gmail.com>
Date: Fri, 18 Jul 2008 21:21:57 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807180236o7d4a3b21t7756e325ae27bef7@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080718013855.f0poewmohkwckcog-cebfxv@webmail.spamcop.net>
	<ca0f59980807172318w11441436md1d23c394a29de0c@mail.gmail.com>
	<ca0f59980807172322t4eeac29fne9c65aaecfbe6aae@mail.gmail.com>
	<ca0f59980807180236o7d4a3b21t7756e325ae27bef7@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Warnings in kern/dl.c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 18 Jul 2008 13:22:03 -0000

Hi,

Oh, it seems kern/dl.c is not used by grub-mkimage, so it should be ok
to revert back to GRUB_CPU_SIZEOF_VOID_P.

--
Bean


