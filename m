Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NWIO0-0000vJ-HC
	for mharc-grub-devel@gnu.org; Sat, 16 Jan 2010 18:48:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NWINy-0000uJ-HS
	for grub-devel@gnu.org; Sat, 16 Jan 2010 18:48:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NWINx-0000tK-Nb
	for grub-devel@gnu.org; Sat, 16 Jan 2010 18:48:53 -0500
Received: from [199.232.76.173] (port=38745 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NWINx-0000tD-KH
	for grub-devel@gnu.org; Sat, 16 Jan 2010 18:48:53 -0500
Received: from qw-out-1920.google.com ([74.125.92.147]:31607)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jordan.uggla@gmail.com>) id 1NWINx-00007K-2a
	for grub-devel@gnu.org; Sat, 16 Jan 2010 18:48:53 -0500
Received: by qw-out-1920.google.com with SMTP id 4so581075qwk.24
	for <grub-devel@gnu.org>; Sat, 16 Jan 2010 15:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:from:date:message-id:subject:to:content-type;
	bh=O0Zw5xjGur9cc1XJvoG0fNXFwFW/+B7phnJgNILVUuw=;
	b=trUFr0/eh9gIDmL7C8PCMHa+HU89bLaP6gvbmX7NTRSJTgI12Y83ein5o1glfS9eRc
	4+PQ0zrgUJ1cmE59aCZiIpidlkYxrNGqmMHw5RwtJnvhP+hDyTFmwQ8ga2zuOFeuauLa
	NcFd4D6JyIAFhgylZ43iZ+VOZXxHcuKUGaH3Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=L3a5UMsVQFHp3LEAd9d6k17i115Hqqh1Mnfa5g4kUfi4GIurj3HejrP7bg+r9QKoGc
	uvwNRye81r98+w4Ws5oABwSOfC1bF8vz641NpVA0MFE24WDJOTAG4f0+4PH7Wi8MDYNC
	XkXJP6zIXXtj6Mllzb+4f77K2p7d4sGLM66Bk=
MIME-Version: 1.0
Received: by 10.220.128.1 with SMTP id i1mr2091200vcs.27.1263685732098; Sat, 
	16 Jan 2010 15:48:52 -0800 (PST)
In-Reply-To: <4B4F88B0.8060009@web.de>
References: <4B4F88B0.8060009@web.de>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Sat, 16 Jan 2010 15:48:32 -0800
Message-ID: <9dd6c8711001161548y24d7f872n213081fbef30ba7e@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: lua 'grub.run' does not return message text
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
X-List-Received-Date: Sat, 16 Jan 2010 23:48:55 -0000

On Thu, Jan 14, 2010 at 1:12 PM,  <edgar.soldin@web.de> wrote:
> When I run
>
> err,msg = grub.run("ls")
>
> only the variable err is filled with the exit code.
> msg is still nil .. I saw documentation that grub.run is supposed to return
> the output in the second variable.

In the latest bzr ( pushed a few minutes ago ) the interface matches
what is documented in http://grub.enbug.org/LUASupport . Be careful
though, it's only the error message that is returned, not the output
of "ls". And an error message is only returned if there is an error.
For example:

errno, err_msg = grub.run( "ls /boot") --Outputs "grub/"
print( errno, err_msg ) -- Outputs "0        nil"

errno, err_msg = grub.run( "ls /boot/nonexistent" ) -- Outputs nothing
print( errno, err_msg ) -- Outputs "5        file not found"

If you want to actually list and store devices / files from lua you
should use grub.enum_device() and grub.enum_file() .

-- 
Jordan Uggla ( Jordan_U on irc.freenode.net )


