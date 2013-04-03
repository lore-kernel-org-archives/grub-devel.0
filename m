Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UNQUA-0006pE-UZ
	for mharc-grub-devel@gnu.org; Wed, 03 Apr 2013 12:24:30 -0400
Received: from eggs.gnu.org ([208.118.235.92]:57695)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNQU6-0006oy-Gk
	for grub-devel@gnu.org; Wed, 03 Apr 2013 12:24:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNQU3-0007LB-3N
	for grub-devel@gnu.org; Wed, 03 Apr 2013 12:24:26 -0400
Received: from mail-wi0-x229.google.com ([2a00:1450:400c:c05::229]:34641)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNQU2-0007Gr-Sr
	for grub-devel@gnu.org; Wed, 03 Apr 2013 12:24:23 -0400
Received: by mail-wi0-f169.google.com with SMTP id c10so4518794wiw.2
	for <grub-devel@gnu.org>; Wed, 03 Apr 2013 09:24:21 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=x-received:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent:x-gm-message-state;
	bh=WAhsv+X0jyr5810yq+4o1Y0f/yrBq+Ei2dhk9VHOxnY=;
	b=n23EnX62sBxoCxYSm77dlVw/+CwKrYLSeU/2I4qTmbTtQHsPJUopskBWlNJyB+K7Po
	PzpcCPkaXe5VRhUAlhokX0tp13toRgSF3tRhx9pdl8oVWD64fPO0jDYRvkk1EW5gWN95
	/eBXPz1CosPEC5QXbJtulPh3Yb8o1dv3uQzWdP9FFwa7GA0a6t9XGbqnqxu+WB1xTWVA
	cqvQUqBbz13JtZvKi8CMM/OKW3m4jZ73xiym94MX95V5RShxtgk8cW9hdTaYufL89EVK
	Op/7C2zyVmzgOWHZ4RALLKIx4YYiTd3TTBXjTuTdUhsls2MXB2HCdcGSeZnfWs4Py8eO
	tpuA==
X-Received: by 10.180.76.84 with SMTP id i20mr3878114wiw.9.1365006261715;
	Wed, 03 Apr 2013 09:24:21 -0700 (PDT)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPS id fp2sm25874154wib.7.2013.04.03.09.24.19
	(version=TLSv1 cipher=RC4-SHA bits=128/128);
	Wed, 03 Apr 2013 09:24:20 -0700 (PDT)
Date: Wed, 3 Apr 2013 16:24:51 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 3/7] Initial support for U-Boot platforms
Message-ID: <20130403162451.GK23069@rocoto.smurfnet.nu>
References: <CAF7UmSxMHnoT6fy7bMoAMxJVta=es2Ona_CfYOghncONg_dA4g@mail.gmail.com>
	<515710E6.6090500@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <515710E6.6090500@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Gm-Message-State: ALoCoQl87zRghFBADgPyVXqVuIDBOrWlN5WlfUVPALfw9wq6hOYE3wwKzZsiE6EsLgobSZ9m3V7F
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::229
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
X-List-Received-Date: Wed, 03 Apr 2013 16:24:29 -0000

On Sat, Mar 30, 2013 at 05:20:54PM +0100, Francesco Lavra wrote:
> Mostly cosmetic comments from my side here...
 
Typos will be fixed.

> On 03/24/2013 06:01 PM, Leif Lindholm wrote:
> [...]
> > === added file 'grub-core/kern/uboot/init.c'
> > --- grub-core/kern/uboot/init.c	1970-01-01 00:00:00 +0000
> > +++ grub-core/kern/uboot/init.c	2013-03-24 12:58:23 +0000
> [...]
> > +/*
> > + * grub_machine_get_bootlocation():
> > + *   Called from kern/main.c, which expects a device name (minus parentheses)
> > + *   and a filesystem path back, if any are known.
> > + *   Any returned values must be pointers to dynamically allocated strings.
> > + */
> > +void
> > +grub_machine_get_bootlocation (char **device, char **path)
> > +{
> > +  char *tmp;
> > +
> > +  tmp = uboot_env_get ("grub_bootdev");
> > +  if (tmp)
> > +    {
> > +      *device = grub_malloc (grub_strlen (tmp) + 1);
> > +      if (*device == NULL)
> > +	return;
> > +      grub_strncpy (*device, tmp, grub_strlen (tmp) + 1);
> 
> Why not simply call grub_strcpy (*device, tmp)?
 
Because I am an overtly paranoid person. :)

[...]

> > === added file 'grub-core/kern/uboot/uboot.c'
> > --- grub-core/kern/uboot/uboot.c	1970-01-01 00:00:00 +0000
> > +++ grub-core/kern/uboot/uboot.c	2013-03-24 12:58:23 +0000
> [...]
> > +/* All functions below are wrappers around the uboot_syscall() function */
> > +
> > +/*
> > + * int API_getc(int *c)
> > + */
> > +int
> > +uboot_getc (void)
> 
> The comment preceding the function does not correspond to the function
> prototype. This applies as well to all the subsequent functions in this
> file.

This was a probably misguided way of showing what the "receiving end" of
the call ended up being (in U-Boot). I should either document this somewhere
or just drop these. Does anyone see any value in keeping them around?
 
> > === added file 'include/grub/uboot/uboot.h'
> > --- include/grub/uboot/uboot.h	1970-01-01 00:00:00 +0000
> > +++ include/grub/uboot/uboot.h	2013-03-24 12:58:23 +0000
[...]
> > +/* All functions below are wrappers around the uboot_syscall() function */
> > +
> > +/*
> > + * int API_getc(int *c)
> > + */
> > +int uboot_getc (void);
> 
> Same as for kern/uboot/uboot.c: the comments preceding the functions do
> not correspond to the function prototypes.
 
Same reason. Same question.

/
    Leif

