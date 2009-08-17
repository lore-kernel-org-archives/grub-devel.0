Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Md3nR-0003R8-MR
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2009 11:06:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Md3nQ-0003R1-RI
	for grub-devel@gnu.org; Mon, 17 Aug 2009 11:06:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Md3nM-0003Pq-A6
	for grub-devel@gnu.org; Mon, 17 Aug 2009 11:06:52 -0400
Received: from [199.232.76.173] (port=52771 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Md3nM-0003Pn-71
	for grub-devel@gnu.org; Mon, 17 Aug 2009 11:06:48 -0400
Received: from wa-out-1112.google.com ([209.85.146.179]:17549)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1Md3nL-0007AT-PP
	for grub-devel@gnu.org; Mon, 17 Aug 2009 11:06:47 -0400
Received: by wa-out-1112.google.com with SMTP id n7so446530wag.26
	for <grub-devel@gnu.org>; Mon, 17 Aug 2009 08:06:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=Tx1zP5B8fijbUIpfLGdnXiCiHL8sCI0Bin5fmSVOZ+E=;
	b=nNRAhpLBRuwLBwXGMvH5M1Wqa85R/C3SGyaDNJk+VMJadzo6114QAmr3C/cAsZE+2t
	D7FMwckHyn3OcWkt8fezrQlgWvhxnHbu4AQ7QeKyvYajBZ9heJ8buuL0TfCIwGD11o0r
	F40WiLYqr9kilOFuyeZBpps+r4H6r1b/IAUu0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=aKCUTCXjurhcf+PVlUXHK/tJ+dJ7j+Rqsb6OBygg1DoaShc8icKyT4ArH/UyaySbcp
	cDlUOPuydGSCXHS/avUi3g8fdqtXcwXroZPIMS/MPUh4rC5D0H0174gBkuI8sT1EJSiN
	tslRKqJ7n5AAWx+rn9Pl2uqmKdWzNFiWtQq74=
Received: by 10.115.100.22 with SMTP id c22mr4878629wam.58.1250521603537;
	Mon, 17 Aug 2009 08:06:43 -0700 (PDT)
Received: from shiva.selfip.org ([115.187.40.217])
	by mx.google.com with ESMTPS id k37sm3410227waf.42.2009.08.17.08.06.41
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 17 Aug 2009 08:06:42 -0700 (PDT)
Date: Mon, 17 Aug 2009 20:31:22 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20090817203122.391e8eb6@shiva.selfip.org>
In-Reply-To: <20090817131203.GC32551@thorin>
References: <5277f7fa0908132205p1c7b74d4v275e45819a221c2@mail.gmail.com>
	<874osax2cs.fsf@xs4all.nl>
	<5277f7fa0908140213h7ad3691ao847b782ef9b00970@mail.gmail.com>
	<20090817131203.GC32551@thorin>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.16.1; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: we need a doc too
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
X-List-Received-Date: Mon, 17 Aug 2009 15:06:53 -0000

On Mon, 17 Aug 2009 15:12:04 +0200
Robert Millan <rmh@aybabtu.com> wrote:

> On Fri, Aug 14, 2009 at 02:43:46PM +0530, J.Bakshi wrote:
> > On Fri, Aug 14, 2009 at 1:18 PM, Marco Gerards<mgerards@xs4all.nl>
> > wrote:
> > > Hi,
> > >
> > > "J.Bakshi" <bakshi12@gmail.com> writes:
> > >
> > >> It is nice to see that grub 1.97 is on its way. Everyone is
> > >> waiting for this power pack. But we also need a good doc for it.
> > >> The wiki is out-dated.
> > >
> > > You are completely right. __Do you volunteer to write
> > > documentation?
> > >
> > I am interested to wtite doc for newbies. My previous doc on legacy
> > grub can be found at
> > http://jbakshi.50webs.com/Linux_tutorial/GRUB/GNU%20GRUB%20simplified.html
> > 
> > I am curious to write on gfxterm, theme, password protection ,
> > hidden menu etc . To do this I need more and more info
> 
> We need help with the manual.  There are no GRUB Legacy-specific
> sections anymore, but critical parts are missing.  Can you help with
> that?
> 

I am afraid to say; but I have never written any manual before. If the materials are there and the guide-line is available then I like to have that experience too. the only factor is time. If a short time restriction is there then I am not the right person to do it.


