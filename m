Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHj68-0002wH-Kg
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 12:09:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHj67-0002uk-6S
	for grub-devel@gnu.org; Wed, 23 Jan 2008 12:09:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHj65-0002t9-Jz
	for grub-devel@gnu.org; Wed, 23 Jan 2008 12:09:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHj65-0002sx-FY
	for grub-devel@gnu.org; Wed, 23 Jan 2008 12:09:09 -0500
Received: from rv-out-0910.google.com ([209.85.198.184])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JHj64-0003wf-Vd
	for grub-devel@gnu.org; Wed, 23 Jan 2008 12:09:09 -0500
Received: by rv-out-0910.google.com with SMTP id c27so4131763rvf.6
	for <grub-devel@gnu.org>; Wed, 23 Jan 2008 09:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=+JaCn1pW7S7+352/V37eQWdeHHBpc5vrRfo7xDSbH4s=;
	b=ZygjgEbr1gnpQ8Ns7/pHrxRzCzHsMhUrf8N8kCKckkVoylSNJXgrOubtpFis8oC3/MCPYuvtFLWY//UJmRx3o0O5smEVgd63rdrQ7pK59w6OIv56dCj4wInLCXTyfj5FqNslN/5qYKtnjR3ojIbB6+XtNWEMmSZCaNOgejTNMII=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=rIHBVpuJJL7t+vrHubUlHjlEgmBqFcB8mNZ+L2PH5hf7Tr+RxWyjD3UNFNd5hDrwiCWj6IQ728U6fTJ7URHsi+9rKyjPcWidoQ2Y3vFMmbs+86xVQ+D9OPFATarjAl5PLiRujpvHnBQnffAvAyuOfcEVuEOPh01UuTpIiTOrVYg=
Received: by 10.140.251.1 with SMTP id y1mr6477534rvh.292.1201107743443;
	Wed, 23 Jan 2008 09:02:23 -0800 (PST)
Received: by 10.141.82.5 with HTTP; Wed, 23 Jan 2008 09:02:23 -0800 (PST)
Message-ID: <ca0f59980801230902i1905fdf5m90689b1ad450e457@mail.gmail.com>
Date: Thu, 24 Jan 2008 01:02:23 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <47976145.8050507@prolly.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <4794EC4B.8080301@prolly.org> <87bq7crcug.fsf@xs4all.nl>
	<20080123115724.GF27060@thorin> <47976145.8050507@prolly.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: netboot/UNDI status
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
X-List-Received-Date: Wed, 23 Jan 2008 17:09:11 -0000

On Jan 23, 2008 11:46 PM, Douglas Ward <douglas.ward@prolly.org> wrote:
> Robert Millan wrote:
> > On Wed, Jan 23, 2008 at 12:38:31PM +0100, Marco Gerards wrote:
> >
> >> But to be honest, there are more important issues than networking in
> >> the short term...
> >>
> >
> > ACK.  Let's focus on what GRUB excels at, instead of trying to compete
> > with etherboot just yet...
> >
> >
> actually what i need isn't something that competes with etherboot/gpxe
> but something that competes with pxelinux.

UNDI support is not difficult, i have written one for grub4dos. maybe
i can port it to grub2 sometime.

-- 
Bean


