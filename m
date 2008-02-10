Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JO8OX-0005eR-K2
	for mharc-grub-devel@gnu.org; Sun, 10 Feb 2008 04:22:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JO8OV-0005ZD-JD
	for grub-devel@gnu.org; Sun, 10 Feb 2008 04:22:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JO8OU-0005Vu-AZ
	for grub-devel@gnu.org; Sun, 10 Feb 2008 04:22:38 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JO8OU-0005VM-1B
	for grub-devel@gnu.org; Sun, 10 Feb 2008 04:22:38 -0500
Received: from pne-smtpout4-sn2.hy.skanova.net ([81.228.8.154])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1JO8OT-0004Z4-4q
	for grub-devel@gnu.org; Sun, 10 Feb 2008 04:22:37 -0500
Received: from [127.0.0.1] (88.193.32.97) by pne-smtpout4-sn2.hy.skanova.net
	(7.3.129) id 478BE663001692B5 for grub-devel@gnu.org;
	Sun, 10 Feb 2008 10:22:11 +0100
Message-ID: <47AEC25E.3050807@nic.fi>
Date: Sun, 10 Feb 2008 11:22:38 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.9 (Windows/20071031)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980802091041g7971cffeq74083b91bb229c5e@mail.gmail.com>	<fol7j5$481$1@ger.gmane.org>
	<ca0f59980802092133k7e02406et94f7daf26df44367@mail.gmail.com>
In-Reply-To: <ca0f59980802092133k7e02406et94f7daf26df44367@mail.gmail.com>
X-Enigmail-Version: 0.95.6
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: Quoted-Printable
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (beta)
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
X-List-Received-Date: Sun, 10 Feb 2008 09:22:40 -0000

Bean wrote:
> On Feb 10, 2008 5:57 AM, walt <wa1ter@myrealbox.com> wrote:
>> Bean wrote:
>>> Hi,
>>>
>>> This patch add a.out support for multiboot. It also support the boot2
>>> loader (a.out format) of freebsd:
>>>
>>> set root=3D(hd0,0,a)
>>> aout_freebsd /boot/loader
>>> boot
>>>
>>> 2008-02-10  Bean<bean123ch@gmail.com> ...
>> Hi Bean, and thanks for the patch.  Unfortunately, the patch is malfor=
med
>> in at least two places and also has whitespace corruption.  I did my b=
est
>> to edit the patch by hand until it seemed to apply okay, but I don't t=
rust
>> my results.
>>
>> I have this same patch corruption problem with many of your posts.  Ca=
n
>> you change the way you attach patches somehow?  Maybe change email cli=
ent?
>> Anyone else have a suggestion?
>>
>> Bean, can you download your own patch from the mailing list and see if=
 it
>> will apply to your own code?
>=20
> i'm using the web interface to send patch, maybe it cause some
> problem. here is the
> raw diff file, it should be fine.

Hi,

I looked differences of your patch attachments as compared with others=20
that seems to be working nicely. When you copy'n'paste they will get=20
broken.

Here is example from my message (mail client was Thunderbird):

Content-Type: text/plain;
  name=3D"unknown_glyph.diff"
Content-Disposition: inline;
  filename=3D"unknown_glyph.diff"
Content-Transfer-Encoding: Base64

And here is example from your email:

Content-Type: application/octet-stream; name=3Da3.diff
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fch5ujm00
Content-Disposition: attachment; filename=3Da3.diff

With a quick check, gmail indeed does send them as binary as default=20
when using Opera. Then I configured Opera to understand diff files (eg.=20
that they are "text/plain"), after that gmail sent patches nicely.=20
Perhaps you could add new MIME type to your web browser to handle "diff"=20
file extesions as "text/plain"?

Thanks,
Vesa J=E4=E4skel=E4inen


