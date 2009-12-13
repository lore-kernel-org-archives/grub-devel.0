Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NJja7-0003WV-Bo
	for mharc-grub-devel@gnu.org; Sun, 13 Dec 2009 03:13:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NJja4-0003VM-Eb
	for grub-devel@gnu.org; Sun, 13 Dec 2009 03:13:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NJja2-0003UT-Qn
	for grub-devel@gnu.org; Sun, 13 Dec 2009 03:13:27 -0500
Received: from [199.232.76.173] (port=57045 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NJja2-0003U2-Ju
	for grub-devel@gnu.org; Sun, 13 Dec 2009 03:13:26 -0500
Received: from web113201.mail.gq1.yahoo.com ([98.136.165.122]:35297)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <love4boobies@yahoo.com>) id 1NJja2-0004z4-71
	for grub-devel@gnu.org; Sun, 13 Dec 2009 03:13:26 -0500
Received: (qmail 31649 invoked by uid 60001); 13 Dec 2009 08:13:22 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1260692002; bh=yqJMEsrfYKJPSR5swKtTRHSE/sOKvVF2EXg9Gbj9ILg=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=ltJhna0NAD4NIxqnNEyLa/tamOsk9SwkuCZmV6oV/5jhKh/Nw5hz0C75Mnp4mGBMc3+yPdteWHyztTiqNZI9EPnoAoShg3KibV7mk3vxxWkSMg8sIuZH6Q9Rblfou+4pydg0QzOhO+fci0Ub/+1BSZtCva/GGh/nTVodJWcFQkA=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=QUyj3/kjvSXguwJVvRMeZYLkmsJsOVJ4uh4Tt4AQpvPw0sx2EkJSbQK4BfHAgOi6r/dLaUBb78Tqq/DJr6oPxkZRc8/ohj9mBlaaweDzlv/PbdquDPRPmaAjQiW5jiwEV5p91Y1moq96BZ0FF/RT7ThDbdCpis/Fn3f0EvxkoB4=;
Message-ID: <998914.30654.qm@web113201.mail.gq1.yahoo.com>
X-YMail-OSG: sXK3e7EVM1labs50ssCf2uJ_1pozluHukB9ykseZJzDyCx_brjXReBZBtk9NL4OPtDuc4qtxr78h1vDeASGE0ufkNiEanFOB.Vs_WtCar4K8QP_4MgydtJt.cRBHvKcaJ88SOviMDWK2A1rjtbesQuhtLC4SNqHaBiNn4S3v6TfcHVVwoayRGD5BtBRbcvwhcIS.j6XCSwrYmosfSVNgSqOJIHq4QcmhRMKcsrL8vZspDYA7GXFDPp0yR3.v0yjnO3U-
Received: from [79.114.78.92] by web113201.mail.gq1.yahoo.com via HTTP;
	Sun, 13 Dec 2009 00:13:21 PST
X-Mailer: YahooMailRC/240.3 YahooMailWebService/0.8.100.260964
References: <20091207150831.GA8047@thorin> <4B201BC7.2050703@gmail.com>
	<20091209220351.GJ7093@thorin> <4B202212.2090201@gmail.com>
	<20091210010103.GC15546@thorin>
	<d019d53c0912092306i3ae430fbl8aee7120d05e2cb3@mail.gmail.com>
Date: Sun, 13 Dec 2009 00:13:21 -0800 (PST)
From: Bogdan <love4boobies@yahoo.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <d019d53c0912092306i3ae430fbl8aee7120d05e2cb3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: my plan for Multiboot 2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 13 Dec 2009 08:13:28 -0000

Is it just me or does this whole thing on abandoning Multiboot 2 seem like a terrible idea? (That's a retorical question since I've already talked to several people in the OSDev community about it.) The only reason why people still use Multiboot is because it's the best we've got. It's not flexible and it's way behind the needs of current OSes.

Instead of several versions of Multiboot 1 popping up for other CPU architectures we could just have Multiboot 2. One day people will finally realise that no one can cope with Multiboot 1 anymore and by then we'll need to support both Multiboot 1 and Multiboot 2 in all kernels/boot loaders even for non-x86 architectures.

Cheers,
Bogdan



      


