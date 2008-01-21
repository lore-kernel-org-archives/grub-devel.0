Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JH1lN-0008RU-PJ
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2008 13:52:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JH1lL-0008RL-K9
	for grub-devel@gnu.org; Mon, 21 Jan 2008 13:52:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JH1lJ-0008Q1-QT
	for grub-devel@gnu.org; Mon, 21 Jan 2008 13:52:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JH1lJ-0008Pr-Jc
	for grub-devel@gnu.org; Mon, 21 Jan 2008 13:52:49 -0500
Received: from rv-out-0910.google.com ([209.85.198.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mathias87@gmail.com>) id 1JH1lJ-0006wy-Lg
	for grub-devel@gnu.org; Mon, 21 Jan 2008 13:52:49 -0500
Received: by rv-out-0910.google.com with SMTP id c27so3122695rvf.6
	for <grub-devel@gnu.org>; Mon, 21 Jan 2008 10:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=zCL3YrRhDL78ziAqEI2JIavajjTkPmmOp7S/L+tOxPA=;
	b=gwStN6GgKFjlZLTzoPfMOmiGce50LcyZ6PaLZ04MkDTS8AfwNl9ZVDc4cfVEzCf1zzdnew73Y97JITmuXvuJJJKtLWjrfGxYkDdnKqiJQMvfBSIMAzey1P8TYyqXVMjvF3DcX89ouvVP+6zATtU5212wIQTdBCQS4pqQUpfma1o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=gP5q/8in5bJCXp+k66+WECW3N0L5RVPLQQwbM6GxHHy/LYMfpcSBkxhAkdUJTu23Kdy5VEV16H/jeaZzfSyVNqkxBciAwDqVO8Cb6WYCxAqAyskXVTR18nkoYj9W/vYdBdDKb/pK7E1QyFWQpenNRwSVEDiDM9fooxxd5faIhks=
Received: by 10.140.147.18 with SMTP id u18mr4670589rvd.202.1200941567693;
	Mon, 21 Jan 2008 10:52:47 -0800 (PST)
Received: by 10.141.162.14 with HTTP; Mon, 21 Jan 2008 10:52:47 -0800 (PST)
Message-ID: <372630030801211052v63f9ffb0p2b1dff3264c14567@mail.gmail.com>
Date: Mon, 21 Jan 2008 19:52:47 +0100
From: "=?ISO-8859-1?Q?Mathias_H=E4llman?=" <mathias87@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87d4rv837k.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <372630030801210953w4a6537f6nfdf7dd53ee096324@mail.gmail.com>
	<87d4rv837k.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Wrong prefix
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
X-List-Received-Date: Mon, 21 Jan 2008 18:52:51 -0000

device.map does not get overwritten, no. And nothing changes when I edit it=
.
One thing I discovered when confirming this though, is that the
devices seem to jump around depending on what hdd I've selected to
boot from in bios.

grub-mkdevicemap takes my 4 sata's as (hd0-3) and my 1 ide as (hd4).
When I boot, the ide always seem to be (hd0), then the 4 sata's as
(hd1-4). (this is how I edited my device.map)
I've always wanted to boot from my ide (hd0), and then load linux from
the boot partition on my first sata. (hd1) Though now when I tried to
boot from some other sata instead, this one and my ide becomes (hd1)
and (hd0) in some order, making my first sata with the boot partition
appear at (hd2), also wrecking my grub.cfg..
I hope this didn't become too confusing.. Perhaps this info is of some
value though.

On Jan 21, 2008 7:04 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
>
> "Mathias H=E4llman" <mathias87@gmail.com> writes:
>
> Hi,
>
> > I got the latest version of grub2 from the cvs repository, built it,
> > and installed it. Then I edited grub.cfg and ran grub-install
> > succesfully.
> > Now when I boot, the prefix is wrong. It is always set to
> > (hd0,6)/grub, while I want it to be set to (hd1,6)/grub.
> > I have also tried editing devices.map, but this doesn't help.
> > I've installed grub on the mbr of (hd0), and I have the boot partition
> > on (hd1,6). (hd0,6) does not exist.
> > Anyone know how to fix this?
>
> Does device.map get overwritten after installing now?  If changing
> device.map doesn't have any effect, it seems to be a bug to me.
>
> --
> Marco
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


