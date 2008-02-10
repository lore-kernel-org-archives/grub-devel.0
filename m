Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JO8n8-0007IY-NT
	for mharc-grub-devel@gnu.org; Sun, 10 Feb 2008 04:48:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JO8n5-0007HL-9P
	for grub-devel@gnu.org; Sun, 10 Feb 2008 04:48:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JO8n3-0007GL-Dr
	for grub-devel@gnu.org; Sun, 10 Feb 2008 04:48:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JO8n3-0007G8-6i
	for grub-devel@gnu.org; Sun, 10 Feb 2008 04:48:01 -0500
Received: from ti-out-0910.google.com ([209.85.142.191])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JO8n2-0008QQ-NO
	for grub-devel@gnu.org; Sun, 10 Feb 2008 04:48:01 -0500
Received: by ti-out-0910.google.com with SMTP id a20so182219tia.10
	for <grub-devel@gnu.org>; Sun, 10 Feb 2008 01:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=XaR4Rr8ZdXgxCizjeFHj0WSNMOHMdBlxLV0qvCtyZMw=;
	b=Wgq7tQWvRXjiX9/x0xvsKzEo2dr1oeHfGRWNkUgvrNWSCpUwTOh6cuJHC4h2JjAa16C6fzvJ2/hkDCGjw05vjDWqchcK6GS59ZvYx0mKM56282W7sIdONnZY/0oiBwEJBQlx1gspJT9YQL1lZkaFRgKZh5r2B+8sZ0wf/i77Qt4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=ngg8BJKc6mN86+RFwc43ZcFmOvg1ow3GbQSD1sEkrOXjhfbC1zQYFh1Bd2oaXD+RGh9icPXfDjsoGaIpVhU5kNcq29KcHrs+3JFRrJUuUUb4CBe3BS6DALYEEQtA0uW3Q23ShpW50E66bTL/ipt6cRVNDWQG8nIaRN0gB57RX8Q=
Received: by 10.110.26.10 with SMTP id 10mr7922910tiz.54.1202636878526;
	Sun, 10 Feb 2008 01:47:58 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Sun, 10 Feb 2008 01:47:58 -0800 (PST)
Message-ID: <ca0f59980802100147r7af2a927o5220deffef4debd0@mail.gmail.com>
Date: Sun, 10 Feb 2008 17:47:58 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <47AEC25E.3050807@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <ca0f59980802091041g7971cffeq74083b91bb229c5e@mail.gmail.com>
	<fol7j5$481$1@ger.gmane.org>
	<ca0f59980802092133k7e02406et94f7daf26df44367@mail.gmail.com>
	<47AEC25E.3050807@nic.fi>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] a.out support for multiboot and freebsd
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
X-List-Received-Date: Sun, 10 Feb 2008 09:48:03 -0000

On Feb 10, 2008 5:22 PM, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wrote:
>
> Bean wrote:
> > On Feb 10, 2008 5:57 AM, walt <wa1ter@myrealbox.com> wrote:
> >> Bean wrote:
> >>> Hi,
> >>>
> >>> This patch add a.out support for multiboot. It also support the boot2
> >>> loader (a.out format) of freebsd:
> >>>
> >>> set root=3D(hd0,0,a)
> >>> aout_freebsd /boot/loader
> >>> boot
> >>>
> >>> 2008-02-10  Bean<bean123ch@gmail.com> ...
> >> Hi Bean, and thanks for the patch.  Unfortunately, the patch is malfor=
med
> >> in at least two places and also has whitespace corruption.  I did my b=
est
> >> to edit the patch by hand until it seemed to apply okay, but I don't t=
rust
> >> my results.
> >>
> >> I have this same patch corruption problem with many of your posts.  Ca=
n
> >> you change the way you attach patches somehow?  Maybe change email cli=
ent?
> >> Anyone else have a suggestion?
> >>
> >> Bean, can you download your own patch from the mailing list and see if=
 it
> >> will apply to your own code?
> >
> > i'm using the web interface to send patch, maybe it cause some
> > problem. here is the
> > raw diff file, it should be fine.
>
> Hi,
>
> I looked differences of your patch attachments as compared with others
> that seems to be working nicely. When you copy'n'paste they will get
> broken.
>
> Here is example from my message (mail client was Thunderbird):
>
> Content-Type: text/plain;
>   name=3D"unknown_glyph.diff"
> Content-Disposition: inline;
>   filename=3D"unknown_glyph.diff"
> Content-Transfer-Encoding: Base64
>
> And here is example from your email:
>
> Content-Type: application/octet-stream; name=3Da3.diff
> Content-Transfer-Encoding: base64
> X-Attachment-Id: f_fch5ujm00
> Content-Disposition: attachment; filename=3Da3.diff
>
> With a quick check, gmail indeed does send them as binary as default
> when using Opera. Then I configured Opera to understand diff files (eg.
> that they are "text/plain"), after that gmail sent patches nicely.
> Perhaps you could add new MIME type to your web browser to handle "diff"
> file extesions as "text/plain"?

I'm using firefox, is there a way to add MIME types ? or maybe i can
rename the patch files as *.txt.

--=20
Bean


