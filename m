Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LlN8O-00075D-Ov
	for mharc-grub-devel@gnu.org; Sun, 22 Mar 2009 08:50:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LlN8O-00074k-75
	for grub-devel@gnu.org; Sun, 22 Mar 2009 08:50:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LlN8M-00073e-13
	for grub-devel@gnu.org; Sun, 22 Mar 2009 08:50:35 -0400
Received: from [199.232.76.173] (port=51145 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LlN8L-00073X-SK
	for grub-devel@gnu.org; Sun, 22 Mar 2009 08:50:33 -0400
Received: from mail.nexedi.com ([91.121.25.85]:57793 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1LlN8L-0005XA-Ga
	for grub-devel@gnu.org; Sun, 22 Mar 2009 08:50:33 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id ADC6B3D9F4
	for <grub-devel@gnu.org>; Sun, 22 Mar 2009 13:50:28 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 22 Mar 2009 21:50:22 +0900
User-Agent: KMail/1.9.10
References: <49A50DA2.20604@netsyncro.com> <200903221601.36503.okuji@enbug.org>
	<20090322122923.GA2005@thorin>
In-Reply-To: <20090322122923.GA2005@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200903222150.22839.okuji@enbug.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Migrating to GRUB 2 in Debian (Re: Interesting GSoC project
	ideas for 09)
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
X-List-Received-Date: Sun, 22 Mar 2009 12:50:36 -0000

On Sunday 22 March 2009 21:29:23 Robert Millan wrote:
> On Sun, Mar 22, 2009 at 04:01:35PM +0900, Yoshinori K. Okuji wrote:
> > I will work towards this direction. I will first fix up the sector
> > handling and change the format to plain text. Naming changes are quite
> > trivial, so they can be done later.
>
> I notice some changes went in for the new implementation.  Do you plan to
> add the grub-mkconfig magic as well?  That will make this feature
> inmediately available to end users.

No, not yet. My commits are some preparation and random bugfixes, as I found 
some bugs when reading code. I will also have to think of how to "savedefault 
fallback" in GRUB 2.

Regards,
Okuji


