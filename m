Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D8nxW-0005v9-5n
	for mharc-grub-devel@gnu.org; Tue, 08 Mar 2005 18:17:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D8nxN-0005qg-20
	for grub-devel@gnu.org; Tue, 08 Mar 2005 18:17:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D8nxI-0005oP-Of
	for grub-devel@gnu.org; Tue, 08 Mar 2005 18:17:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D8nxI-0005mL-IQ
	for grub-devel@gnu.org; Tue, 08 Mar 2005 18:17:36 -0500
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D8nci-0003iS-9q
	for grub-devel@gnu.org; Tue, 08 Mar 2005 17:56:20 -0500
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 62D8CFEE83C1
	for <grub-devel@gnu.org>; Tue,  8 Mar 2005 23:56:17 +0100 (CET)
Received: from 127.0.0.1 ([127.0.0.1] helo=localhost) by ASSP-nospam ;
	8 Mar 05 22:56:17 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 8 Mar 2005 23:56:16 +0100
User-Agent: KMail/1.7.1
References: <200503022248.27208.okuji@enbug.org>
	<87mztdlv91.fsf@student.han.nl>
In-Reply-To: <87mztdlv91.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200503082356.17005.okuji@enbug.org>
Subject: Re: dist files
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
X-List-Received-Date: Tue, 08 Mar 2005 23:17:46 -0000

On Tuesday 08 March 2005 09:48 pm, Marco Gerards wrote:
> Unfortunately I know little about building processes.  I see that it
> was not updated and I also think automating this process would be
> wise.  Does no one have any idea how to do this?

As far as I know, there are three ways to do this:

1. Automake determines if a file should be distributed based on Makefile.am 
and some special rules (such as configure). It is difficult for us to use, 
because we have arch-specific makefiles (this might be feasible if I make 
genmk.rb to generate another piece of makefile which specifies all 
distributed files).

2. A combination of CVS and a small tool can generate a distribution fairly 
easily. I can simply export files in the CVS and regenerate some files if 
necessary.

3. A file called MANIFEST is used in many projects. This is basically the same 
as our way. The file lists all files (sometimes with wildcards).

Okuji


