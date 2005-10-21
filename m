Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ET3Lf-00046n-Rx
	for mharc-grub-devel@gnu.org; Fri, 21 Oct 2005 16:18:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ET3Ld-00046e-RU
	for grub-devel@gnu.org; Fri, 21 Oct 2005 16:18:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ET3LZ-00046J-Vg
	for grub-devel@gnu.org; Fri, 21 Oct 2005 16:18:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ET3LZ-00046G-Rp
	for grub-devel@gnu.org; Fri, 21 Oct 2005 16:18:37 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ET3LT-0006G0-Ev
	for grub-devel@gnu.org; Fri, 21 Oct 2005 16:18:31 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 43C753C73204A
	for <grub-devel@gnu.org>; Sat, 22 Oct 2005 00:50:31 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	21 Oct 05 22:50:30 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 21 Oct 2005 22:18:26 +0200
User-Agent: KMail/1.7.2
References: <1129923494.2588.21.camel@compaq.thuisdomein>
In-Reply-To: <1129923494.2588.21.camel@compaq.thuisdomein>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200510212218.27037.okuji@enbug.org>
Subject: Re: grub-setup: --no-boot option?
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
X-List-Received-Date: Fri, 21 Oct 2005 20:18:42 -0000

On Friday 21 October 2005 09:38 pm, Paul Bolle wrote:
> 1) Both these commands (entered at the GRUB 0.95 command line) will get
> me the GRUB 1.91 prompt :
>  - kernel (hd0,2)/boot/grub/core.img
>    boot
>  - chainload (hd0,2)+1
>    boot
>
> Am I correct in thinking these commands are essentially the same now?
> GRUB2 seems to launch identically with both commands. Or are there side
> effects I have overlooked?

When you install GRUB into (hd0,2), they are the same.

> 2) If there are no (serious) side effects, would it be an idea to add an
> "--no-boot" option to grub-setup? This option should then ensure that no
> boot sectors will be changed so the only the effect of grub-setup would
> be some (small but important) changes to a (specified or default)
> core.img. This should make it somewhat safer to try GRUB2 (as MBR and
> boot sectors will be left unchanged) without risking your current setup,
> shouldn't it?

In this case, you can invoke grub-mkimage directly.

Okuji


