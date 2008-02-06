Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMm2U-0001kU-9j
	for mharc-grub-devel@gnu.org; Wed, 06 Feb 2008 10:18:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMm2S-0001ip-F3
	for grub-devel@gnu.org; Wed, 06 Feb 2008 10:18:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMm2Q-0001i8-PJ
	for grub-devel@gnu.org; Wed, 06 Feb 2008 10:18:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMm2Q-0001i4-M2
	for grub-devel@gnu.org; Wed, 06 Feb 2008 10:18:14 -0500
Received: from ti-out-0910.google.com ([209.85.142.189])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JMm2P-00018Q-1n
	for grub-devel@gnu.org; Wed, 06 Feb 2008 10:18:14 -0500
Received: by ti-out-0910.google.com with SMTP id a20so492461tia.10
	for <grub-devel@gnu.org>; Wed, 06 Feb 2008 07:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=F1ocILZZraxgboI1vv2dxqXN9N4Y+7w/toxhbYE1+90=;
	b=oBZXEEJuf3pAPwGDgLH7FRmDtSGeT3aUgXQBRHtaxSOtlPHHPpCMkxbPWLEXjC+zMGmjRSGUc39kYR3M95Dd0nVq1SWYKaXfs9tgwFic1UXMUCsVBMhP7AzOqEjwJ2ptDMwlmnlqwVrEFXQvo9EHckDFzKqLLW5rnXbPUYvAOro=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Ify813ZP9CxdAsmrVo7Oox7kaB9OE6pm+ZLHAjlC2F6HvRTS9pW60FRqH5HTRVHQ4GMGIKJBV+5pElXipzGLkDCjObsAVHMvLkm0G9u9MwYZGKvOx/ZcQWTx6hcPk0S0zGcxeWYKXLwvS4iO4rmC72lsoa+hN3rUNZtD74+cdPk=
Received: by 10.110.17.6 with SMTP id 6mr5192901tiq.0.1202311090585;
	Wed, 06 Feb 2008 07:18:10 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Wed, 6 Feb 2008 07:18:10 -0800 (PST)
Message-ID: <ca0f59980802060718q71f3769bjdefb84ba6e034216@mail.gmail.com>
Date: Wed, 6 Feb 2008 23:18:10 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080206121450.GC22114@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080203163933.GJ1756@kirkkit.kollasch.net>
	<fo4si9$21c$1@ger.gmane.org>
	<20080205202322.GL1756@kirkkit.kollasch.net>
	<1202261023.460.4.camel@k9.localnet> <20080206121450.GC22114@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: multiboot2 vs. grub2 implementation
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
X-List-Received-Date: Wed, 06 Feb 2008 15:18:16 -0000

On Feb 6, 2008 8:14 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Tue, Feb 05, 2008 at 05:23:44PM -0800, walt wrote:
> >
> > On Tue, 2008-02-05 at 14:23 -0600, jakllsch@kollasch.net wrote:
> > > On Sun, Feb 03, 2008 at 09:11:23AM -0800, walt wrote:
> > > > jakllsch@kollasch.net wrote:
> > > >> Hi,
> > > >>
> > > >> In the course of actually trying to use the MultibootDraft, I've
> > > >> discovered
> > > >> some places where the draft and the grub2 implementation differ...
> > > >
> > > > Hi Jonathan,
> > > >
> > > > Are you using grub2/cvs with or without Bean's latest multiboot patch?
> > >
> > > I tend not to be aware of these things.  I'm using stock sources.
> > >
> > > > It still hasn't been committed, and I was about to ask about it anyway.
> > > > Without that patch, multiboot doesn't work.
> > >
> > > Hmm.
> >
> > Agreed :o)  Bean's patch had some whitespace corruption anyway, so here
> > it is again, diffed against today's latest cvs grub2:
>
> If you just fixed whitespace, it is better if we just use patch -l or Bean
> fixes it.  Otherwise it means more paperwork and legal stuff :-/
>
> Bean, where you going to commit that patch?

if the patch is ok, i can check it in.

-- 
Bean


