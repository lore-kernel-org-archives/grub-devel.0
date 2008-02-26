Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JU8Kf-0004E2-0R
	for mharc-grub-devel@gnu.org; Tue, 26 Feb 2008 17:31:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JU8Kc-0004Dr-OQ
	for grub-devel@gnu.org; Tue, 26 Feb 2008 17:31:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JU8Ka-0004D5-Uj
	for grub-devel@gnu.org; Tue, 26 Feb 2008 17:31:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JU8Ka-0004Cx-QR
	for grub-devel@gnu.org; Tue, 26 Feb 2008 17:31:24 -0500
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1JU8Ka-0001J1-FR
	for grub-devel@gnu.org; Tue, 26 Feb 2008 17:31:24 -0500
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 6E5CD3D92A
	for <grub-devel@gnu.org>; Tue, 26 Feb 2008 23:39:44 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 26 Feb 2008 23:31:20 +0100
User-Agent: KMail/1.9.4
References: <19f34abd0802240401m29b95768tb0d69b8f1af6a1f9@mail.gmail.com>
In-Reply-To: <19f34abd0802240401m29b95768tb0d69b8f1af6a1f9@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200802262331.20313.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Multiboot Specification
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
X-List-Received-Date: Tue, 26 Feb 2008 22:31:27 -0000

On Sunday 24 February 2008 13:01, Vegard Nossum wrote:
> I have a question/comment regarding the Multiboot Specification. Since
> loaders need to read/load an object file anyway, wouldn't it be more
> appropriate to look for the multiboot header by looking up either a
> symbol name or a section name, rather than searching for a magic
> number within the first 8K bytes of the image?

No, because of the so-called a.out kludge. Since there are many (minor) 
executable formats in this world, it is crucial to provide a 
format-independent way in the Multiboot Speicification.

> This shouldn't be very difficult to implement for loaders, it would
> make loading safer (more reliable), and it would remove an otherwise
> artificial limitation. (It wouldn't have to be a requirement, but it
> could be a supplement to the magic number solution.)
>
> How would I proceed to suggest this change? :-)

Unless you have a convincing argument for the change, I wouldn't accept it.

All I can think of is about how to support IA-64. But my knowledge on IA-64 is 
too limited, so I cannot make a good decision about it by myself.

Okuji


