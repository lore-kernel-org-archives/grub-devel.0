Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UNRpW-0003aF-Am
	for mharc-grub-devel@gnu.org; Wed, 03 Apr 2013 13:50:38 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52170)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNRpP-0003Sv-En
	for grub-devel@gnu.org; Wed, 03 Apr 2013 13:50:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNRpM-0006Ev-LS
	for grub-devel@gnu.org; Wed, 03 Apr 2013 13:50:31 -0400
Received: from mail-we0-x22d.google.com ([2a00:1450:400c:c03::22d]:64823)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNRpM-0006Ej-GJ
	for grub-devel@gnu.org; Wed, 03 Apr 2013 13:50:28 -0400
Received: by mail-we0-f173.google.com with SMTP id t57so1349434wey.4
	for <grub-devel@gnu.org>; Wed, 03 Apr 2013 10:50:27 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=x-received:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent:x-gm-message-state;
	bh=5qPsPzyPkMGLwoxJ/aLwJLrwNQh0HKps1f7x6+hrmeU=;
	b=pdXVfatnOOqXvGca05X7DbtwMyPbhk5zGiUp+MXhWYgGK27Kwbuau2d/tE274ZwEFM
	FODxuSEMCPVy6Tte7WZ3b9Q/2qrWlMZ6oCkLQ6CxUCVxdCNrvBu0KuCqK15cOX7tZle1
	N946EGu6n34ANMSlU3gesxPMw3kpVQ4QoTel1gHydeMQpW/jE+HPkLPbYX2oa4H0JZAc
	7+mZGBO87eqUSSn7UrkbJLeLDrCHTNSM5UMG2aewVbE+0GJyUVL8XCMb5xiDiKzf9cIL
	A20izC5H/WJi7tQZWFEq0ijw9tRDo08qf9hy44TZdzOCItUR9fuSkANQvrXCdfUq0++n
	bn2w==
X-Received: by 10.180.103.65 with SMTP id fu1mr4307290wib.4.1365011416927;
	Wed, 03 Apr 2013 10:50:16 -0700 (PDT)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPS id o5sm10719381wix.3.2013.04.03.10.50.14
	(version=TLSv1 cipher=RC4-SHA bits=128/128);
	Wed, 03 Apr 2013 10:50:16 -0700 (PDT)
Date: Wed, 3 Apr 2013 17:50:46 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 7/7] Add support for ARM UEFI ("EFI") platforms
Message-ID: <20130403175046.GN23069@rocoto.smurfnet.nu>
References: <CAF7UmSwNhDDbgthWQJF-jVJhPp_Fjy8C7sD7UhFoih79PHjS6g@mail.gmail.com>
	<5158F171.6030702@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5158F171.6030702@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Gm-Message-State: ALoCoQleQcONwFjcGBDRABqcspErxOtMLFPBYKLC6TeFGfS463Ca24AvOvOcJI1g0PTkLzf/y6w5
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22d
Cc: phcoder@gmail.com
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
X-List-Received-Date: Wed, 03 Apr 2013 17:50:35 -0000

On Mon, Apr 01, 2013 at 04:31:13AM +0200, Vladimir '??-coder/phcoder' Serbinenko wrote:
> > +static grub_uint64_t
> 
> > +grub_efi_get_time_ms(void)
> > +{
> > +  grub_efi_time_t now;
> > +  grub_uint64_t retval;
> > +  grub_efi_status_t status;
> > +
> > +  status = efi_call_2 (grub_efi_system_table->runtime_services->get_time,
> > +		       &now, NULL);
> > +  if (status != GRUB_EFI_SUCCESS)
> > +    {
> > +      grub_printf("No time!\n");
> > +      return 0;
> 
> This is about the worse thing you can do. It will make any timeout go wrong.
 
What would be a better way?

> > +    }
> > +  retval = now.year * 365 * 24 * 60 * 60 * 1000;
> > +  retval += now.month * 30 * 24 * 60 * 60 * 1000;
> > +  retval += now.day * 24 * 60 * 60 * 1000;
> > +  retval += now.hour * 60 * 60 * 1000;
> > +  retval += now.minute * 60 * 1000;
> > +  retval += now.second * 1000;
> > +  retval += now.nanosecond / 1000;
> > + 
> > +  grub_dprintf("timer", "timestamp: 0x%llx\n", retval);
> > +
> > +  return retval;
> 
> This is almost a verbatim copy of what we had for i386 efi before but it
> went haywire in many ways. Like jumps forward or backward around end of
> month or when one sets datetime. Or around the summer/winter timezone
> transition.
> Does ARM have anything like TSC?
 
Not standardised and architecturally required.
The closest thing we have in base ARMv7-A is the performance monitor
cycle counter - but the performance monitor extension is "strongly
recommended" rather than required.

> > +static inline grub_size_t
> > +page_align (grub_size_t size)
> > +{
> > +  return (size + (1 << 12) - 1) & (~((1 << 12) - 1));
> > +}
> 
> We already have ALIGN_UP

In my defense, that is a verbatim copy from loader/ia64/efi/linux.c :)
There is a comment in that file that some code that I am now copying
in my port might be better to move to efi/mm.c...

/
    Leif

