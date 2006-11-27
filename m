Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GodNg-0007Dw-VT
	for mharc-grub-devel@gnu.org; Mon, 27 Nov 2006 05:06:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GodNe-0007CQ-Ls
	for grub-devel@gnu.org; Mon, 27 Nov 2006 05:06:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GodNc-0007Ap-Ej
	for grub-devel@gnu.org; Mon, 27 Nov 2006 05:06:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GodNc-0007AX-8r
	for grub-devel@gnu.org; Mon, 27 Nov 2006 05:06:28 -0500
Received: from [64.233.182.188] (helo=nf-out-0910.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GodNb-0006f9-Pl
	for grub-devel@gnu.org; Mon, 27 Nov 2006 05:06:28 -0500
Received: by nf-out-0910.google.com with SMTP id d4so2188907nfe
	for <grub-devel@gnu.org>; Mon, 27 Nov 2006 02:06:26 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=Ha2u0IoLYKph9LISXXMjTB6NKgQAvOO0P0j/XwdW8ZZfPhyNi8qW5a0Pnd+plKIK3VBCVuY5zkpnaXBXJSPoqNU/xhbjDch6m+d/HogjofKX8VfUUpqW/btZUsObHAuC9T+jd25J3GKgcpNlzAt8u3Sot2eZM2C7NUZX3J1QkpI=
Received: by 10.49.41.12 with SMTP id t12mr10030139nfj.1164621986373;
	Mon, 27 Nov 2006 02:06:26 -0800 (PST)
Received: by 10.49.87.17 with HTTP; Mon, 27 Nov 2006 02:06:26 -0800 (PST)
Message-ID: <212696550611270206k3869a96yd4d77be66520dc53@mail.gmail.com>
Date: Mon, 27 Nov 2006 18:06:26 +0800
From: "zhihang wang" <zhihang.wang@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <212696550611221633u6dbbf7acoa56d357a1cd1e1dc@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_30249_11401748.1164621986314"
References: <212696550611221633u6dbbf7acoa56d357a1cd1e1dc@mail.gmail.com>
Subject: Re: how can I boot xp with grub? How to load ntldr?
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
X-List-Received-Date: Mon, 27 Nov 2006 10:06:31 -0000

------=_Part_30249_11401748.1164621986314
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Nobody?

On 11/23/06, zhihang wang <zhihang.wang@gmail.com> wrote:
>
> There are something wrong with my mbr information.
> I installed xp on (hd0,0), ubuntu on (hd0,1). Now I can't boot my pc
> directly from the hardisk. I can only boot it from my flash (u) disk.
> Because there is a grub for dos on my flash disk, I can use the grub.
> Then I can type
> kernel (hd0,1)/vmlinuz root=/dev/hda2
> initrd (hd0,1)/initrd.img
> boot
> So that I can boot my pc and entered the ubuntu.
> But how can I enter the xp?
> Is it possible?
>
> --
> Best Regards
> zhihang wang




-- 
Best Regards
zhihang wang

------=_Part_30249_11401748.1164621986314
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Nobody?<br><br><div><span class="gmail_quote">On 11/23/06, <b class="gmail_sendername">zhihang wang</b> &lt;<a href="mailto:zhihang.wang@gmail.com">zhihang.wang@gmail.com</a>&gt; wrote:</span><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
There are something wrong with my mbr information.<br>I installed xp on (hd0,0), ubuntu on (hd0,1). Now I can't boot my pc directly from the hardisk. I can only boot it from my flash (u) disk.<br>Because there is a grub for dos on my flash disk, I can use the grub.
<br>Then I can type<br>kernel (hd0,1)/vmlinuz root=/dev/hda2<br>initrd (hd0,1)/initrd.img<br>boot<br>So that I can boot my pc and entered the ubuntu.<br>But how can I enter the xp?<br>Is it possible?<br clear="all"><br>-- 
<br>Best Regards<br><span class="sg">zhihang wang

</span></blockquote></div><br><br clear="all"><br>-- <br>Best Regards<br>zhihang wang

------=_Part_30249_11401748.1164621986314--


