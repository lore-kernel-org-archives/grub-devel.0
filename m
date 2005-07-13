Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DsoRT-0006pu-CW
	for mharc-grub-devel@gnu.org; Wed, 13 Jul 2005 17:06:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DsoRN-0006nH-So
	for grub-devel@gnu.org; Wed, 13 Jul 2005 17:06:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DsoRG-0006jU-4m
	for grub-devel@gnu.org; Wed, 13 Jul 2005 17:06:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DsoRE-0006hX-OX
	for grub-devel@gnu.org; Wed, 13 Jul 2005 17:06:40 -0400
Received: from [217.12.11.36] (helo=smtp005.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DsoS5-0003Ki-Qu
	for grub-devel@gnu.org; Wed, 13 Jul 2005 17:07:34 -0400
Received: (qmail 22389 invoked from network); 13 Jul 2005 20:59:23 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=e1EFfE+WB0lYLlUyTjCZLuyZShhjwTqgfTjSenqiYZwVOUehpbn2NnPKbaum9casebplIdECQZwNg+R063ToHzanvYz6RRBfayBna7jrFHGg7JWEKVoB08C/UDbx45wT0ei/rYlTEdPwMK05n2f6UBH9rBK3PvbCzR2aVBcR+6Q=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.181.220 with
	plain)
	by smtp005.mail.ukl.yahoo.com with SMTP; 13 Jul 2005 20:59:23 -0000
Message-ID: <42D580AA.90705@yahoo.fr>
Date: Wed, 13 Jul 2005 22:59:22 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D4129A.6010802@yahoo.fr> <87fyuiadbf.fsf@student.han.nl>
In-Reply-To: <87fyuiadbf.fsf@student.han.nl>
X-Enigmail-Version: 0.91.0.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] sparc64 (common & specific files)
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
X-List-Received-Date: Wed, 13 Jul 2005 21:06:51 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Marco Gerards wrote:
> Thanks a lot for your porting work, you are doing a great job!  You
> definitely set the world record GRUB porting. :)

I would have been much slower without the whole working ppc port, as I
had all the functions I needed. And it is not over yet, because we can't
boot anything from it for the moment. I'll try to work on it as fast as
I can this summer.

>>Index: kern/dl.c
>>===================================================================
>>RCS file: /cvsroot/grub/grub2/kern/dl.c,v
>>retrieving revision 1.10
>>diff -u -p -r1.10 dl.c
>>--- kern/dl.c	14 Feb 2005 18:41:33 -0000	1.10
>>+++ kern/dl.c	12 Jul 2005 18:51:52 -0000
>>@@ -618,7 +618,10 @@ grub_dl_load (const char *name)
>>     return mod;
>>   
>>   if (! grub_dl_dir)
>>-    grub_fatal ("module dir is not initialized yet");
>>+    {
>>+      grub_error(0,"module dir is not initialized yet");
>>+      return 0;
>>+    }
> 
> 
> Can you explain this?

Hollis told me it should have been only an error.
I was getting this fatal in the early stages of porting (after I got the
ieee calls working and before I got the mm.c problems).
So I left it in the final patch.
Hollis, could you confirm / infirm that ?

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC1YCqFEQoKRQyjtURAheHAJ9lja5g7Bt5SmF88/8VvNxFmSeRswCeOhRZ
5AKMcEx2eCYeRwal2U1pc6w=
=pqHf
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



