Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E5DHE-0000BM-P3
	for mharc-grub-devel@gnu.org; Tue, 16 Aug 2005 22:03:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E5DH9-00007C-1D
	for grub-devel@gnu.org; Tue, 16 Aug 2005 22:03:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E5DH3-0008V1-6i
	for grub-devel@gnu.org; Tue, 16 Aug 2005 22:03:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E5DH2-0008TL-3I
	for grub-devel@gnu.org; Tue, 16 Aug 2005 22:03:24 -0400
Received: from [209.86.89.65] (helo=smtpauth05.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E5DPu-0003OR-3z
	for grub-devel@gnu.org; Tue, 16 Aug 2005 22:12:34 -0400
Received: from [63.246.184.80] (helo=[192.168.0.103])
	by smtpauth05.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1E5DAG-0000or-EX
	for grub-devel@gnu.org; Tue, 16 Aug 2005 21:56:24 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <4302332F.3070601@nic.fi>
References: <4302332F.3070601@nic.fi>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Message-Id: <36ea489896f5082561204f59879db5d8@penguinppc.org>
Content-Transfer-Encoding: quoted-printable
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 16 Aug 2005 20:56:23 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec799f6b7e87481484661ee9fbe666c54499350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: Removal of conf/*.mk files?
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
X-List-Received-Date: Wed, 17 Aug 2005 02:03:32 -0000

On Aug 16, 2005, at 1:40 PM, Vesa J=E4=E4skel=E4inen wrote:
>
> Should we schedule removal of *.mk files from conf's directory and add
> them to .cvsignore ?
>
> Those files will be regenerated anyway and in my opinion they should=20=

> not
> reside on CVS. It just generates additional versions to both .rmk and
> .mk files when modifications are being made.

They might be there because not many people use ruby?

-Hollis=



