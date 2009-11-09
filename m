Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7WVb-0000ic-Ue
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2009 10:50:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7WVa-0000h7-1d
	for grub-devel@gnu.org; Mon, 09 Nov 2009 10:50:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7WVY-0000g0-F2
	for grub-devel@gnu.org; Mon, 09 Nov 2009 10:50:21 -0500
Received: from [199.232.76.173] (port=54933 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7WVY-0000fh-34
	for grub-devel@gnu.org; Mon, 09 Nov 2009 10:50:20 -0500
Received: from fg-out-1718.google.com ([72.14.220.155]:29055)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1N7WVX-0004S0-8R
	for grub-devel@gnu.org; Mon, 09 Nov 2009 10:50:19 -0500
Received: by fg-out-1718.google.com with SMTP id l26so1397916fgb.12
	for <grub-devel@gnu.org>; Mon, 09 Nov 2009 07:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=kf6mwIMYSG0EHsPvd5K02vzE5S33p8e+N6AVqYpJmz8=;
	b=iv5n8kE7w/rb2WMNrImpcbDF6niXSSPfQxNs4Glv7Bj7/aowSBvzMRUdTQL+NpoEru
	ijPa5TiyyJq9KHSJa+/JKvl++njLS4FniyZLaRu/X3ZvM//9iDVXwoFK2aGDCc9F7SZi
	564WtiAmn7cPgjAN29c7D+pF/ke/HjDegIel4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=t9mJW1uDlwbPzhRKY//ez5og7fz7dYKo/vpMXD3j2ghoaDcbsEF7y2sRr+R6FNFs1F
	H2275hkXPspQTm7707L/ndqoQb68xFltDyx14QUghFVl81OchfXBK/4KsKkl5JN4s1h0
	4CsAmvRyVSowjsx02BJWMVBcRXmzSCGoP284M=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.237.18 with SMTP id k18mr8337693fgh.51.1257781818124; Mon, 
	09 Nov 2009 07:50:18 -0800 (PST)
In-Reply-To: <20091108161342.GA6803@thorin>
References: <20091022203206.GA6773@thorin> <4AE1C046.8000404@gmail.com> 
	<20091024123656.GA28987@thorin> <4AE38810.3040707@gmail.com> 
	<20091108161342.GA6803@thorin>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Mon, 9 Nov 2009 16:49:58 +0100
X-Google-Sender-Auth: a159bc179e31fccc
Message-ID: <a5d587fb0911090749t65d5a45aobcda29475971c6d@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Bazaar as main repository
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
X-List-Received-Date: Mon, 09 Nov 2009 15:50:22 -0000

2009/11/8 Robert Millan <rmh@aybabtu.com>:
>
> Hi,
>
> Vladimir would like to do this move; =C2=A0I would like too, and can only=
 assume
> that Colin Watson would be satisfied with it.
>
> So far nobody protested, and we finally sorted out the corruption problem=
s.
>
> I stop resyncing with SVN now. =C2=A0All developers are encouraged to com=
mit
> directly to Bazaar (either trunk, experimental or personal branch dependi=
ng
> on the nature of changes).

Hello,

is there a tool similar to git-svn that would import bzr repository into gi=
t?

Or will the be the bzr development mirrored in the svn repository?

brz is very obscure system and even if it's good it may be hard to get
started with.

Thanks

Michal


