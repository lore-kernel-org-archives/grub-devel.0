Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kans3-0006R1-Gn
	for mharc-grub-devel@gnu.org; Wed, 03 Sep 2008 04:37:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kans1-0006QF-C6
	for grub-devel@gnu.org; Wed, 03 Sep 2008 04:37:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kanry-0006P5-HK
	for grub-devel@gnu.org; Wed, 03 Sep 2008 04:37:44 -0400
Received: from [199.232.76.173] (port=59119 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kanry-0006P0-4h
	for grub-devel@gnu.org; Wed, 03 Sep 2008 04:37:42 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:37561)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Kanrx-0000z0-Ni
	for grub-devel@gnu.org; Wed, 03 Sep 2008 04:37:42 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1643420tia.10
	for <grub-devel@gnu.org>; Wed, 03 Sep 2008 01:37:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=H08CYqwwGYeBVZmqBBMiyPcZoVmWQpzRUtqt3xfpwiw=;
	b=SHXwAV5eDhwq+iiWkLhs7rN28wxNdnNcbVMlg8T/6IIX3kbVYx9ch1WD29isokjGU5
	phJI4VGeLONdxxHp+vyfiRnMjQg4cva3hVoP5aFJnzd0OPlwQwJKj2T8NP/VwImJMyX3
	6Bk7PNPV+tDMSaGEjZhylDRst+PXqTQY91A8Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=HBfQGzAjarJqwlJweT5uMX8ZnGQhGRkQP8xx0oRM876PDKxsD7yQ/zizL4DJREbNYR
	T7BS8OrTQDh2d6BYIpWgCqy7n6eb7uMHJkXzbAUis/OTu+B8sVBszvhfO6LGeSH5dldu
	kQaqTqvS+IryGEgQKoVXdm62i8EbVyeCcxLiw=
Received: by 10.110.49.6 with SMTP id w6mr10952907tiw.6.1220431059539;
	Wed, 03 Sep 2008 01:37:39 -0700 (PDT)
Received: by 10.110.57.17 with HTTP; Wed, 3 Sep 2008 01:37:39 -0700 (PDT)
Message-ID: <ca0f59980809030137p7922dafbj6faf687f2ed06d8c@mail.gmail.com>
Date: Wed, 3 Sep 2008 16:37:39 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1220425162.4164.12.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1220373834.6359.42.camel@fz.local>
	<1220375405.6359.45.camel@fz.local> <20080902192740.GD9070@thorin>
	<48BD977A.5090305@nic.fi> <20080902134732.1f1a0f04@gibibit.com>
	<1220425162.4164.12.camel@fz.local>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC] make output of compiling a bit less verbose to make
	warnings more visible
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
X-List-Received-Date: Wed, 03 Sep 2008 08:37:45 -0000

On Wed, Sep 3, 2008 at 2:59 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> There exists even a thing called `GNU automake' which converts
> Makefile.am files to Makefile.in
> I never used it though, so I don't really know if it would be easier
> with it then in that ruby stuff currently used.
>
> I'd really love to have this, but if these overrides are not acceptable
> then I doubt we will have it ever.
> I would need ages to find out how to do it with that ruby stuff or even
> how to rewrite the whole build system :(
> I myself wrote only some small little Makefiles not Makefile.am not
> Makefile.in but a final small Makefile.

Hi,

I think automake can't do the job. The grub2 build process is
complicated. For example, it needs to go through all the object files
to generate the module dependence trunk, and append it to *.o to form
the final *.mod. I believe it's very tricky to write a automake script
to handle this.

However, I don't like that it uses ruby to generate makefiles. Ruby is
not a standard component, so there is a chance that user don't install
it. I guess perl would be better.

-- 
Bean


