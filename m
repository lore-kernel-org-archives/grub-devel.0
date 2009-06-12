Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MFFKa-0006Ph-Ir
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2009 18:34:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MFFKY-0006PS-J5
	for grub-devel@gnu.org; Fri, 12 Jun 2009 18:34:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MFFKT-0006P8-D0
	for grub-devel@gnu.org; Fri, 12 Jun 2009 18:34:37 -0400
Received: from [199.232.76.173] (port=37103 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MFFKT-0006P5-7i
	for grub-devel@gnu.org; Fri, 12 Jun 2009 18:34:33 -0400
Received: from mail-bw0-f216.google.com ([209.85.218.216]:45580)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MFFKS-0003K0-SR
	for grub-devel@gnu.org; Fri, 12 Jun 2009 18:34:33 -0400
Received: by bwz12 with SMTP id 12so133913bwz.42
	for <grub-devel@gnu.org>; Fri, 12 Jun 2009 15:34:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=80NXFTxnuLgmja7F3yNRXt5Y7vQbEAl8clKyN17O1DQ=;
	b=myN2Y2mqix2w8clZMLIfwlYCYYIjcV7MFUDq8/ZyXHt/A29UXc5W40GFRvLWLR0djo
	Crm5r6lhtnN04Zo7ji3IqF7YIRhmGRlGlXUF0F9oxIlr8TWnP+IYI3MN0r4lUgTGBchc
	p5aN22pTTt0w9JvsWcvNvCmiJMpXXKeF68DJM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=CYn9IhFtLTtYP5oYr2Rj+cQi4ekH6+QZLIEnkhTedMbVECNNJ9mArYoEHsiMxvttq7
	W0WroOEpFWLVfvJ6ZreUB3jy4wI86IHWlwHrrpm9cllXCKm+NhPWDV6MiiZFa8FYZR9b
	yTtSl2xspU1vKUjmCUkEgdnc/kF1FZ3AWy+9o=
MIME-Version: 1.0
Received: by 10.204.77.102 with SMTP id f38mr4103514bkk.65.1244846069292; Fri, 
	12 Jun 2009 15:34:29 -0700 (PDT)
In-Reply-To: <1244844600.15336.11.camel@mj>
References: <d7ead6de0906100352v2d2a43e1y5e4fb4671b72cf51@mail.gmail.com>
	<1244844600.15336.11.camel@mj>
Date: Sat, 13 Jun 2009 00:34:29 +0200
Message-ID: <d7ead6de0906121534u49183cafg17aa5646cf138c42@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] more scripting fixes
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
X-List-Received-Date: Fri, 12 Jun 2009 22:34:39 -0000

On Sat, Jun 13, 2009 at 12:10 AM, Pavel Roskin<proski@gnu.org> wrote:
> On Wed, 2009-06-10 at 12:52 +0200, Vladimir 'phcoder' Serbinenko wrote:
>> + =A0 =A0 =A0 Fix handling of string like \"hello\" and "a
>> + =A0 =A0 =A0 b"
>> +
>> + =A0 =A0 =A0 * script/sh/lexer.c (check_textstate): accept
>> GRUB_PARSER_STATE_ESC
>> + =A0 =A0 =A0 (grub_script_yylex): fix parsing of quoting, escaping and
>> newline
>
> I needed to tweak the patch and remove a trivial chunk from it to make
> it apply to the current sources. =A0The adjusted patch is attached.
> ChangeLog entries should not be part of the patch.
Thank you for rediff but it wasn't really necessary. As for changelog
I don't see for it creates problems for anyone since I commit my
patches myself and for testing this reject doesn't hurt anyway
> But something is still wrong:
>
> grub:sh > echo "a\"b""
> a\b
> grub:sh > echo "a\"b''c
> a\bc
>
> It looks like \" cancels quoting for the subsequent characters, but it
> shouldn't.
Actually the problem is different: escaping in quoting isn't parsed at
all. For first step lexer uses rescue mode parser which isn't that
easy to extend compactly. I think that we should leave rescue mode
parser as it is now and put a better first-step parser in sh.mod. I'll
do it when my todo list scrols to this point
>
> --
> Regards,
> Pavel Roskin
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko


