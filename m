Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCEEg-0007Wa-Bf
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 08:11:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCEEe-0007Up-PD
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:11:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCEEd-0007Sy-Db
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:11:16 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCEEd-0007So-0f
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:11:15 -0500
Received: from py-out-1112.google.com ([64.233.166.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JCEEc-0004po-Qf
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:11:14 -0500
Received: by py-out-1112.google.com with SMTP id u52so10671020pyb.1
	for <grub-devel@gnu.org>; Tue, 08 Jan 2008 05:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=l1klA3MPlCKcNnV40jkYYd6hXEOqFsPJ0kxQFEi/OwM=;
	b=pYE7EFg6uOCr+mkFAuFyq512S+LiT237kVYV7c6PlJPa5gL9rRnvvT6FFPK6FQLvnbxrVbpwO9d9xbK4oMtqs9XDLDzFPC9ih312cIyXF9bkwM6SV98urXHQeolgkV0ME95zLkzk/yv4/lCBhRd3qpQ/RhxzqdV8HFTeBeM0mBI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=jXris3n7wk0MqvlPFg9jg7Z6gpVzQifVYL6MN7u/aowVwKtAsuLqfwzySYzb8SMErHysL3fBTHKMbJorfw2e9cq9Ugg+y9eRfNilyR/CxKoxC8mRdQTxWAXuQY+Qlzej/TTs9a8gTffyzVX4AZqdX4A52zuqdukogquh4QRmvcQ=
Received: by 10.35.79.3 with SMTP id g3mr1786652pyl.3.1199797873409;
	Tue, 08 Jan 2008 05:11:13 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Tue, 8 Jan 2008 05:11:13 -0800 (PST)
Message-ID: <ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
Date: Tue, 8 Jan 2008 21:11:13 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1199736618.7025.9.camel@localhost.localdomain>
	<20080107220751.GB23660@thorin>
	<1199745077.7025.38.camel@localhost.localdomain>
	<20080108092431.GB4044@thorin>
	<1199787703.7671.18.camel@localhost.localdomain>
	<20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: LVM on debian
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
X-List-Received-Date: Tue, 08 Jan 2008 13:11:17 -0000

On Jan 8, 2008 9:06 PM, Bean <bean123ch@gmail.com> wrote:
> On Jan 8, 2008 9:00 PM, Martin Braure de Calignon <braurede@free.fr> wrote:
> >
> > On mar, 2008-01-08 at 13:13 +0100, Robert Millan wrote:
> > > Ok, so you have fonts.  What are the color settings?  (run "set" and check
> > > for menu_color_* variables)
> > set gives the following output :
> > ?=1
>
> Here is the problem ! Some command return error code, then the script
> is not parsed correctly. this problem can be fixed by my parser patch.

I think the most likely command to cause the error is

font (mainvg-usr)/share/grub/unicode.pff
or
terminal gfxterm

-- 
Bean


