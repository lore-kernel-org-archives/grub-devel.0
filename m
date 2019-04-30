Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hLT59-0002N1-Jd
	for mharc-grub-devel@gnu.org; Tue, 30 Apr 2019 09:46:03 -0400
Received: from eggs.gnu.org ([209.51.188.92]:50484)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hLT57-0002Mi-E3
	for grub-devel@gnu.org; Tue, 30 Apr 2019 09:46:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hLT56-00053P-9o
	for grub-devel@gnu.org; Tue, 30 Apr 2019 09:46:01 -0400
Received: from mail-wr1-x444.google.com ([2a00:1450:4864:20::444]:35565)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hLT56-00052X-2K
	for grub-devel@gnu.org; Tue, 30 Apr 2019 09:46:00 -0400
Received: by mail-wr1-x444.google.com with SMTP id f7so12590250wrs.2
	for <grub-devel@gnu.org>; Tue, 30 Apr 2019 06:45:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=67XifekAfmHy+AvBV19RQTKORGH2XZC2gyo09qsvzko=;
	b=FA0QYzA5czCMtUN7DZFfce03Fcr7n2ihfyTuN39Ghi7vtWbBIpxGbIiBajA37nWByU
	EXXYCMJB62/D/FHz4kVl9CKPtvjtADaBT4QEWorZhMHLA6OVV+TfaQvrSoj9ogXLCyaT
	Oe1NqLtkQa61Op4+StjqMwH9HWweTOEXfihIQgEztjjsY5dra2W00zKNe1FaWMy1zM5/
	R90N+nUOFm5y6NqEll8KpQaVcYvgKKJmOL/EnSP/BjiWkjlOrNo/32g8nHc9wiXi4YLx
	AX7K/w/9pK8kFNGYqWOw2t4oAQRSfww1r2nBJZIKaK0x85F4yJui0JfA6FtD5kgI35HT
	VW3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=67XifekAfmHy+AvBV19RQTKORGH2XZC2gyo09qsvzko=;
	b=i5dJEJxKqgveBoBdu7lgwdQaCHNN09Gfw5aMKVgHV33Mxu2suy5me3V+Ppkh3Jcxqf
	YMH1WUh4dR+EXTx/owd0BvAXDjipNWCqGZ3Ot2Kyd/s3DuniaeFkGZnna254eQxIKGtw
	VqKdHNRWi3cMiIvvJDLnxdkWI31AeQ29D3QtLnn6wFMtqJdTXxeThChh+q+w4VktZ1w9
	No2lSI1gdEsaWieeLjHgvvuTrqIy90nleYcb5DXl2Bh8mQOD7SkMwdHWLHFYWU1QWbLB
	cw8lz3OXIN68vxfwr9NN3sbsMF8kpF+WG4Q0xv1qD4nxFtoXx1OPZTAzfgsWTleJsyLC
	dz0A==
X-Gm-Message-State: APjAAAWgF4Dyg1tIXMYhKVeHgMDrHymw1o89OTdcwMQf7ukQgRtHB/dO
	vI2h4+lF3BqpPjHB7gjScSEzmA==
X-Google-Smtp-Source: APXvYqx24Y6VjDvxWm++3QyzhS98mtOzO3iAWetR5qH24oq0jqTTdzTJZxtlOi9ItzgmzkAeL0uJ4A==
X-Received: by 2002:a5d:5447:: with SMTP id w7mr1063587wrv.325.1556631958460; 
	Tue, 30 Apr 2019 06:45:58 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by smtp.gmail.com with ESMTPSA id i30sm3591784wrc.8.2019.04.30.06.45.57
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 30 Apr 2019 06:45:57 -0700 (PDT)
Date: Tue, 30 Apr 2019 14:45:56 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@csgraf.de>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
	Heinrich Schuchardt <xypron.glpk@gmx.de>,
	Julien ROBIN <julien.robin28@free.fr>, Steve McIntyre <steve@einval.com>,
	Colin Watson <cjwatson@ubuntu.com>
Subject: Re: [PATCH] arm: Move trampolines into code section
Message-ID: <20190430134556.fk2ipfia4ef6c3ml@bivouac.eciton.net>
References: <20190430001217.19304-1-agraf@csgraf.de>
	<20190430121423.gxta5es2c3yjlodh@bivouac.eciton.net>
	<FD8D64D1-1440-4B20-97F0-F712A1A50F17@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <FD8D64D1-1440-4B20-97F0-F712A1A50F17@csgraf.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::444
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
X-List-Received-Date: Tue, 30 Apr 2019 13:46:02 -0000

On Tue, Apr 30, 2019 at 03:06:35PM +0200, Alexander Graf wrote:
> > Right, so with a brain that's actually awake:
> > 
> >> ---
> >> util/grub-mkimagexx.c | 29 +++++++++++++----------------
> >> 1 file changed, 13 insertions(+), 16 deletions(-)
> >> 
> >> diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
> >> index 2059890c3..af23fae52 100644
> >> --- a/util/grub-mkimagexx.c
> >> +++ b/util/grub-mkimagexx.c
> >> @@ -2197,25 +2197,10 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const char *kernel_path,
> >>      }
> >>       }
> >> 
> >> -  layout->kernel_size = ALIGN_UP (layout->kernel_size + image_target->vaddr_offset,
> >> -                  image_target->section_align)
> >> -    - image_target->vaddr_offset;
> >> -  layout->exec_size = layout->kernel_size;
> >> -
> >> -  /* .data */
> >> -  for (i = 0, s = smd->sections;
> >> -       i < smd->num_sections;
> >> -       i++, s = (Elf_Shdr *) ((char *) s + smd->section_entsize))
> >> -    if (SUFFIX (is_data_section) (s, image_target))
> >> -      layout->kernel_size = SUFFIX (put_section) (s, i, layout->kernel_size, smd,
> >> -                          image_target);
> >> -
> > 
> > This patch only moves the below ifdef/conditional before the above
> > stanza, which remains unchanged. So this does not affect !armhf at
> > all. The generated diff is less than helpful here.
> > 
> >> #ifdef MKIMAGE_ELF32
> >>   if (image_target->elf_target == EM_ARM)
> >>     {
> >>       grub_size_t tramp;
> >> -      layout->kernel_size = ALIGN_UP (layout->kernel_size + image_target->vaddr_offset,
> >> -                      image_target->section_align) - image_target->vaddr_offset;
> > 
> > *boggle*, so we were double adjusting these on arm? That explains why
> > things were confused/confusing.
> > 
> >> 
> >>       layout->kernel_size = ALIGN_UP (layout->kernel_size, 16);
> >> 
> >> @@ -2223,10 +2208,22 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const char *kernel_path,
> > 
> > However, the line just left out of context here
> > # tramp = arm_get_trampoline_size (e, smd->sections, smd->section_entsize,
> > 
> >>                       smd->num_sections, image_target);
> > 
> > now looks a bit weird. We set "tramp" but never use it.
> > 
> >> 
> >>       layout->tramp_off = layout->kernel_size;
> >> -      layout->kernel_size += ALIGN_UP (tramp, 16);
> > 
> > Because we delete this adjustment.
> > Why is that no longer needed?
> 
> Because it was 2am for me too :). It obviously is needed - otherwise
> we blindly rely on the section padding to fit our trampoline.

Ah, that makes more sense then :)

Well, if you put that adjustment in, and turn this into a 2-patch set
with the offset adjustment one, I think we're good to go.

I think this ought to be 1/2 with the offset adjustment 2/2, to
emphasise this fixes a problem alrady present.

/
    Leif

