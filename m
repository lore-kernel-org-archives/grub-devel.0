Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ME6Ba-0007m0-4J
	for mharc-grub-devel@gnu.org; Tue, 09 Jun 2009 14:36:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ME6BW-0007ih-Uj
	for grub-devel@gnu.org; Tue, 09 Jun 2009 14:36:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ME6BR-0007g6-HJ
	for grub-devel@gnu.org; Tue, 09 Jun 2009 14:36:33 -0400
Received: from [199.232.76.173] (port=34484 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ME6BR-0007g3-A8
	for grub-devel@gnu.org; Tue, 09 Jun 2009 14:36:29 -0400
Received: from mail-bw0-f212.google.com ([209.85.218.212]:61494)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1ME6BQ-0000jC-PQ
	for grub-devel@gnu.org; Tue, 09 Jun 2009 14:36:29 -0400
Received: by bwz8 with SMTP id 8so239621bwz.42
	for <grub-devel@gnu.org>; Tue, 09 Jun 2009 11:36:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=K24AI0bibnQjVMhLlenzTVLMeGVnHWMOIr6F445QM8Q=;
	b=GvUKUoMS2xrh0bzN8v1czlL6sfciMjnqy+ynq+3e2LQy6wC6xPHG/m81yprMV7kkMZ
	yk/lmlAZBnt3GxGPa2iVzA1f6HDGLx48WOK67KZWQ2U6klVUu8/4rEbCObBeeLEzXze5
	4jWmBdkZEYWJ6+EkhoRj11A2ULh2tWKQ3BBk8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=oDyOLjnRaMMN0ZR1aRphyn62e7DFY+0zL+Te5U8Xgv9mFi7wifsHl0E1/u9G9U6TUk
	6PN/Y2jRqiDbyLHBDZFlb4bsMQqYhPBwDcgKP31EKAswGpduqcNEDK5R9H5hjH7oIUaH
	1rtuN6aXTnMVjlJwLuHrxTliYFhrT09h41vmM=
MIME-Version: 1.0
Received: by 10.204.103.129 with SMTP id k1mr338503bko.22.1244572587641; Tue, 
	09 Jun 2009 11:36:27 -0700 (PDT)
In-Reply-To: <87prdibhg4.fsf@tac.ki.iif.hu>
References: <87ab5ap7wr.fsf@tac.ki.iif.hu>
	<d7ead6de0905181236wf533e40l860506e79c8b765c@mail.gmail.com>
	<87zld9l1il.fsf@tac.ki.iif.hu>
	<d7ead6de0906030233s33354e8esbe8bb0a2bbe73a34@mail.gmail.com>
	<87prdibhg4.fsf@tac.ki.iif.hu>
Date: Tue, 9 Jun 2009 20:36:27 +0200
Message-ID: <d7ead6de0906091136s5209349cx10de0af5b8870104@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: porting Grub to Xen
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
X-List-Received-Date: Tue, 09 Jun 2009 18:36:36 -0000

On Fri, Jun 5, 2009 at 9:37 PM, Ferenc Wagner<wferi@niif.hu> wrote:
> "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> writes:
>
>>> Neither have I, but xen-devel says MiniOS is BSD, and should be
>>> acceptable for Grub.
>>
>> If it's under MIT or new BSD license it is. However no code with
>> unclear licensing can be used in grub2
>
> The mini-os code has been reviewed and gained an explicit BSD license
> just now to clear this issue up.
Can you post the link? There are different BSD licenses and we need to
check that it's really compatible. Even if the license is ok I feel
however against making a whole port depending on non-FSF code. If
someone agrees to make is from scratch I would prefer it. If noone
does then I would be ok with you making this port based on stubdom.
However I don't want grub2 to depend on stubdom (this could be
discussed). Then all files based on stubdom will have to be separated
from the main code and correctly aknowledged where it comes from. We
will need a copyright assignment from you. Also we need a permission
from Yoshinori K Okuji or Marco Gerards
> Neither have I, but I'm willing to dig up info on this, just provide
> some explicit questions, please. =A0Anyway, I've got the IRC logs of nyu
> promising to get Grub going on Xen for me. :) =A0On the other hand, Grub
> 0.97 has been ported to Xen already, the code is available in the Xen
> tree under stubdom/grub{.patches}, if you are willing to take a look.
They can be used only if they didn't drop "or later" clause of grub1's
license and only under same terms as BSD code
> --
> Regards,
> Feri.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko


