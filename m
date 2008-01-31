Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKZi0-0001GV-Pt
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 08:44:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKZhy-0001Fo-Rx
	for grub-devel@gnu.org; Thu, 31 Jan 2008 08:44:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKZhy-0001FL-5b
	for grub-devel@gnu.org; Thu, 31 Jan 2008 08:44:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKZhx-0001FE-NP
	for grub-devel@gnu.org; Thu, 31 Jan 2008 08:44:01 -0500
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1JKZhx-0003NG-8S
	for grub-devel@gnu.org; Thu, 31 Jan 2008 08:44:01 -0500
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 2B3693EB26
	for <grub-devel@gnu.org>; Thu, 31 Jan 2008 14:50:36 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 31 Jan 2008 14:43:59 +0100
User-Agent: KMail/1.9.4
References: <1201769188.10303.21.camel@solid.paris.klabs.be>
	<200801311228.51594.okuji@enbug.org>
	<20080131125000.GC15484@thorin>
In-Reply-To: <20080131125000.GC15484@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200801311443.59316.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Docs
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
X-List-Received-Date: Thu, 31 Jan 2008 13:44:03 -0000

On Thursday 31 January 2008 13:50, Robert Millan wrote:
> On Thu, Jan 31, 2008 at 12:28:50PM +0100, Yoshinori K. Okuji wrote:
> > Anyway, the best way of using texinfo is to start from examples. In our
> > case, you can copy the manual from GRUB Legacy, and tweak it. FYI, Emacs
> > supports texinfo very well.
>
> If the manual from GRUB Legacy (or a derived version under the same
> license) is in GFDL with invariant sections or front/back cover texts, I
> won't be able to add this in the Debian package.
>
> Is there a way we can get around this?  GFDL is fine as far as Debian is
> concerned, only invariant sections and front/back cover texts are a
> problem.

The GRUB manual is licensed under the traditional "as-is" term. It was only 
because GFDL hadn't been born yet when I wrote the manual, and I stopped 
working on GRUB Legacy when the FSF urged me to change the license.

As the manual is not so long, and the FSF hasn't published a paper version, we 
can omit Invariant Sections. However, we must change the license to GFDL in 
GRUB 2, anyway. You can see more info here:

http://www.gnu.org/prep/maintain/html_node/License-Notices-for-Documentation.html

If the FSF wants to print it out, I will not hesitate to add Invariant 
Sections. Actually, there was a chance that a printed version would be 
published, but it was not done, because I pointed out that it had some 
incomplete chapters, so not tolerable for the payment, and I didn't make 
effort on finishing them.

Okuji


