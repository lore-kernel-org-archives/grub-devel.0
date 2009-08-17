Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Md4jw-0004pU-08
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2009 12:07:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Md4jt-0004mr-4n
	for grub-devel@gnu.org; Mon, 17 Aug 2009 12:07:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Md4jo-0004iE-12
	for grub-devel@gnu.org; Mon, 17 Aug 2009 12:07:16 -0400
Received: from [199.232.76.173] (port=36444 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Md4jn-0004i4-TC
	for grub-devel@gnu.org; Mon, 17 Aug 2009 12:07:11 -0400
Received: from mail-bw0-f218.google.com ([209.85.218.218]:40430)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Md4jn-0000o7-Dm
	for grub-devel@gnu.org; Mon, 17 Aug 2009 12:07:11 -0400
Received: by bwz18 with SMTP id 18so2285043bwz.31
	for <grub-devel@gnu.org>; Mon, 17 Aug 2009 09:07:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=1oysK4RgfsOm0/KKbJw/UimCxiSCNKR2HRS7CIqaVvo=;
	b=PMHSez/J7F4xNi9vaSFANrrgxRB6V/YIDYlshAJS0NLMrSKcXtFON9xn8UY1zMODqn
	a/IpEHPCLBELNyhXOvdE8Y7n3cEVg8lYswkvE4PpSXGFTWkv6hMdPDkkXA42DO+zamDd
	V9tcM7rA8r++Ou4L3xgiKzDLgXCvlyZ/s36vU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=F8Iui88IZdu8OgYWJ/5m7DjXP10R/HxyJ+TjoMWwsQwCRvBFv6yuve2xkv/hgVirtR
	aYMGr8cXLWDq/knAW3qe/stI6WDDFj8DsaaNyfw6whoZP4FnVBSeUw9jrf2maIWUQBhx
	q8mx4lwt2LDlU7AEE3XQKQdidKfhtWKcV+C9g=
MIME-Version: 1.0
Received: by 10.204.7.220 with SMTP id e28mr2854206bke.210.1250525227486; Mon, 
	17 Aug 2009 09:07:07 -0700 (PDT)
In-Reply-To: <200908171751.57668.michael@gorven.za.net>
References: <200908171751.57668.michael@gorven.za.net>
Date: Mon, 17 Aug 2009 18:07:07 +0200
Message-ID: <d7ead6de0908170907y19fd084cr81b3a1b02f12316d@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Crypto Review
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
X-List-Received-Date: Mon, 17 Aug 2009 16:07:17 -0000

On Mon, Aug 17, 2009 at 5:51 PM, Michael Gorven<michael@gorven.za.net> wrote:
> Hi
>
> I posted my copyright assignment last weekend,
Nice.
> so hopefully that will arrive
> at the FSF soon. In the meantime I have attached some code for review. These
> are the crypto module which manages ciphers and hashes, the SHA1 hash module,
> and the AES cipher module.
>
> The full code is available in a Bazaar repository[1], and I can provide a diff
> or tarball of everything if preferred.
Diff would be nice. Because not all developpers (including me) are
familiar with bzr and it would take time for me to find out how to
request specifically the patch I want to review. Additionally not
posting diff makes inline reply impossible. It's fine to ask people to
test your bzr but for review patch is prefered.
BTW I have xts support ;)
>
> Michael
>
> [1] http://michael.gorven.za.net/bzr/grub/luks
>
> --
> http://michael.gorven.za.net
> PGP Key ID 1E016BE8
> S/MIME Key ID AAF09E0E
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


