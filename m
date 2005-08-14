Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E4K1A-0001id-4D
	for mharc-grub-devel@gnu.org; Sun, 14 Aug 2005 11:03:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E4K13-0001am-05
	for grub-devel@gnu.org; Sun, 14 Aug 2005 11:03:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E4K0s-0001YX-F0
	for grub-devel@gnu.org; Sun, 14 Aug 2005 11:03:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E4K0s-0001WE-9N
	for grub-devel@gnu.org; Sun, 14 Aug 2005 11:03:02 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E4K8m-0002uR-HJ
	for grub-devel@gnu.org; Sun, 14 Aug 2005 11:11:12 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id D0879FF65C04
	for <grub-devel@gnu.org>; Sun, 14 Aug 2005 16:55:38 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	14 Aug 05 14:55:38 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 14 Aug 2005 16:54:28 +0200
User-Agent: KMail/1.7.2
References: <4219D62D.3000109@omniflux.com> <42FD2049.2050903@omniflux.com>
	<87r7cwk6vq.fsf@student.han.nl>
In-Reply-To: <87r7cwk6vq.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508141654.28518.okuji@enbug.org>
Subject: Re: x86 serial support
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
X-List-Received-Date: Sun, 14 Aug 2005 15:03:17 -0000

On Sunday 14 August 2005 15:03, Marco Gerards wrote:
> There are also people using 286 computers, etc.  My opinion is that we
> should focus on the most important things first.  That is vt100/ansi
> support first.  If someone really wants dumb terminal support he can
> explain why and he can implement it if it does not break anything
> else.  What do you think?

"if it does not break anything else" would be quite hard. If someone really 
wants to support dumb terminals, she must also modify the command-line 
interface, like I did in GRUB Legacy.

I agree with you, however. Only if anyone absolutely needs dumb terminal 
support, it should be implemented.

Okuji


