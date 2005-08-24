Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E7t38-00076D-AS
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2005 07:04:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E7t34-00074o-PP
	for grub-devel@gnu.org; Wed, 24 Aug 2005 07:04:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E7t32-00073s-7N
	for grub-devel@gnu.org; Wed, 24 Aug 2005 07:04:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E7t31-00073O-Dw
	for grub-devel@gnu.org; Wed, 24 Aug 2005 07:03:59 -0400
Received: from [217.12.11.33] (helo=smtp002.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1E7t07-0001P7-QR
	for grub-devel@gnu.org; Wed, 24 Aug 2005 07:01:00 -0400
Received: (qmail 38282 invoked from network); 24 Aug 2005 10:59:55 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=gV4c/w7HqLjwl1c+2nE/TIrUhCpSvmFdYxGAOGF3AJ8CoLZjMGEA7A3nBUVgBpGbKLnFcnyFkNhvpb3w6VQCtdGVTZj/hBM6XpO6ZpPkKLjH0Qyrsox/yMYU4P3K/GVoXemC1xjZAIuqfCoyUfwzwtqedXw85S7Zi0S45XN3pBo=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.34.216 with
	plain)
	by smtp002.mail.ukl.yahoo.com with SMTP; 24 Aug 2005 10:59:55 -0000
Message-ID: <430C532C.9070606@yahoo.fr>
Date: Wed, 24 Aug 2005 12:59:56 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.6 (X11/20050802)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <430C286B.5050302@yahoo.fr> <87irxvwth2.fsf@student.han.nl>
In-Reply-To: <87irxvwth2.fsf@student.han.nl>
X-Enigmail-Version: 0.92.0.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Subject: Re: Graphic calls portability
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
X-List-Received-Date: Wed, 24 Aug 2005 11:04:04 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Marco Gerards wrote:
>>-Add a framebuffer handles (like file handles) for later use in
>>framebuffer functions
> Can you explain this?  You mean we need an object for this?

Just something like the return value of the open() C function, so the
"driver".

> What makes 64 bits archs special?

Framebuffer address will be 64bits, handles might not be 32 bits... All
the usual portability stuff. Don't use int instead of grub_size_t for
example.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFDDFMsFEQoKRQyjtURArrfAKCek8sivIdhrwxVcR4tux9urE5t9QCdE4pX
XgTkdM4fJ8QUfocFdSttc+k=
=lvtN
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



