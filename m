Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KA9Fh-00047e-Mp
	for mharc-grub-devel@gnu.org; Sat, 21 Jun 2008 16:00:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KA9Fg-00047O-30
	for grub-devel@gnu.org; Sat, 21 Jun 2008 16:00:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KA9Fd-00046x-Nd
	for grub-devel@gnu.org; Sat, 21 Jun 2008 15:59:58 -0400
Received: from [199.232.76.173] (port=45815 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KA9Fd-00046t-Gk
	for grub-devel@gnu.org; Sat, 21 Jun 2008 15:59:57 -0400
Received: from rv-out-0708.google.com ([209.85.198.240]:8043)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bram.diederik@gmail.com>) id 1KA9Fd-0000Og-3u
	for grub-devel@gnu.org; Sat, 21 Jun 2008 15:59:57 -0400
Received: by rv-out-0708.google.com with SMTP id k29so8389520rvb.6
	for <grub-devel@gnu.org>; Sat, 21 Jun 2008 12:59:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=JXLI1BamWo411vgHmXlysxwiY0tXQAItvIUIlmuRhOU=;
	b=jDhbhSNS2C3MIeh9Q62masy08kMqr5zp+CHk8r2n2hgAKj5DGHaXepx/cvxjNi92CZ
	LdciuVWfBs5MAQa30q1iaFQd5d5NPug5+IkB3GcPqmLqBynmL+sWPjQavL8y0khl0X+b
	MdYGc1VLD3q4G7oIdTIJHE2gKhP2E6LXbg8xI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=Zx1AQb4KH6uOEOC/dV+eD/PzzD291AzcEmGb8jkQGpJSqYAscGQaLBd2RBfX0lOk4Q
	0dAlwtIgCDAzzp+4KlOzSkA+aNW9QE6MBRgwXHl+8SMoERbyNEKReU0pJs+UA+vL5XnE
	zg1TCkofvlg6HI6KteRBbtVwL2XUBZiI+bajQ=
Received: by 10.140.249.20 with SMTP id w20mr9867326rvh.189.1214078396157;
	Sat, 21 Jun 2008 12:59:56 -0700 (PDT)
Received: by 10.151.48.15 with HTTP; Sat, 21 Jun 2008 12:59:56 -0700 (PDT)
Message-ID: <f72b9560806211259n14afea19lfc9a8e3cd3d04a9c@mail.gmail.com>
Date: Sat, 21 Jun 2008 21:59:56 +0200
From: "Bram Diederik" <bram.diederik@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <485D5978.8030700@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <f72b9560806211228p3ea6dd32oe8f7f8008ce3a3fd@mail.gmail.com>
	<485D5978.8030700@nic.fi>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: gfxmode 640 x 480 is smaller then the help list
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
X-List-Received-Date: Sat, 21 Jun 2008 20:00:00 -0000

grub> help

On Sat, Jun 21, 2008 at 9:41 PM, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wro=
te:
> Bram Diederik wrote:
>>
>> the gfxmode=3D640 x 480 is Smaller then the help list.
>> It looks like the width of the help is just to long, (perhaps one or two
>> chars)
>> After every row of help commands there is a empty row,
>> doubling up the needed rows. pushing the upper rows out of the console.
>
> This code will be rewritten during summer so lets see if this problem
> persist.
>
> btw. what help are you talking about ?
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


