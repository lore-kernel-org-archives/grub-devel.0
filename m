Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIgD5-0005Io-3U
	for mharc-grub-devel@gnu.org; Mon, 22 Jun 2009 05:53:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIgD2-0005Fq-Fk
	for grub-devel@gnu.org; Mon, 22 Jun 2009 05:53:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIgCx-0005AA-9u
	for grub-devel@gnu.org; Mon, 22 Jun 2009 05:53:03 -0400
Received: from [199.232.76.173] (port=59512 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIgCv-00059r-Li
	for grub-devel@gnu.org; Mon, 22 Jun 2009 05:52:57 -0400
Received: from aybabtu.com ([69.60.117.155]:45964)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MIgCu-0002ZL-G1
	for grub-devel@gnu.org; Mon, 22 Jun 2009 05:52:57 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIf9v-0006oi-O3
	for grub-devel@gnu.org; Mon, 22 Jun 2009 10:45:48 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIg4j-0002M7-W0
	for grub-devel@gnu.org; Mon, 22 Jun 2009 11:44:29 +0200
Date: Mon, 22 Jun 2009 11:44:29 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090622094429.GB8969@thorin>
References: <ca0f59980906210433j1d89d0a6td3a9add7a427ae11@mail.gmail.com>
	<1245631353.9864.7.camel@mj>
	<ca0f59980906212038y399d300dl65a984e816e6a081@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980906212038y399d300dl65a984e816e6a081@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] File access library for lua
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
X-List-Received-Date: Mon, 22 Jun 2009 09:53:04 -0000

On Mon, Jun 22, 2009 at 11:38:35AM +0800, Bean wrote:
> >
> > I'm feeling uneasy about having a parser in GRUB that is not used by
> > default, but it's not related to the quality of the patch.
> 
> Actually, this is about to change.

I don't mind LUA being supported if it's useful for some users, but I'm
not satisfied with ditching GRUB scripting engine with something external.

We really should discuss it with Marco or Okuji before changing the
default parser to something else.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


