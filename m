Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CISvp-0006Zc-Ig
	for mharc-grub-devel@gnu.org; Fri, 15 Oct 2004 10:19:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CISvn-0006ZE-Ln
	for grub-devel@gnu.org; Fri, 15 Oct 2004 10:19:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CISvm-0006Yt-Op
	for grub-devel@gnu.org; Fri, 15 Oct 2004 10:19:42 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CISvm-0006YK-Gi
	for grub-devel@gnu.org; Fri, 15 Oct 2004 10:19:42 -0400
Received: from [81.228.8.184] (helo=av11-2-sn2.hy.skanova.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CISo7-0008Kf-Fq
	for grub-devel@gnu.org; Fri, 15 Oct 2004 10:11:47 -0400
Received: by av11-2-sn2.hy.skanova.net (Postfix, from userid 502)
	id F34B437F6E; Fri, 15 Oct 2004 16:11:43 +0200 (CEST)
Received: from smtp4-2-sn2.hy.skanova.net (smtp4-2-sn2.hy.skanova.net
	[81.228.8.93])
	by av11-2-sn2.hy.skanova.net (Postfix) with ESMTP id E278237E74
	for <grub-devel@gnu.org>; Fri, 15 Oct 2004 16:11:43 +0200 (CEST)
Received: from angrist.ogun.org (h163n2fls34o865.telia.com [217.211.139.163])
	by smtp4-2-sn2.hy.skanova.net (Postfix) with ESMTP id D6EB737E43
	for <grub-devel@gnu.org>; Fri, 15 Oct 2004 16:11:43 +0200 (CEST)
Received: from [172.25.64.83] (helo=[172.25.64.83])
	by angrist.ogun.org with esmtp (Exim 4.34) id 1CISo4-0000gm-8s
	for grub-devel@gnu.org; Fri, 15 Oct 2004 16:11:44 +0200
Message-ID: <416FDAB3.9020504@ogun.org>
Date: Fri, 15 Oct 2004 16:12:03 +0200
From: Johan Grip <ogun@ogun.org>
User-Agent: Mozilla Thunderbird 0.8 (Windows/20040913)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <878ya8144h.fsf@marco.marco-g.com>
In-Reply-To: <878ya8144h.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Subject: Re: Framebuffer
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
X-List-Received-Date: Fri, 15 Oct 2004 14:19:44 -0000

Marco Gerards wrote:
<SNIP>
> Does this make sense or does this just suck?  I hope many people will
> reply on this so I can start hacking ASAP.
> 
This does indeed make sense. For the project I am involved in, AROS, we 
already use a patched version of GRUB with vesa support in it.

Our patch allows GRUB to set a vesa mode before handing over control to 
the OS, so we do not need to mess with realmode stuff in our code.

So from our perspective this would be a welcomed addition to the GRUB2 
code base.

Kind regards,
   Johan


