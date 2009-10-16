Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mythp-0006Q0-N6
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2009 16:47:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mytho-0006Pj-6i
	for grub-devel@gnu.org; Fri, 16 Oct 2009 16:47:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mythj-0006PA-P5
	for grub-devel@gnu.org; Fri, 16 Oct 2009 16:47:19 -0400
Received: from [199.232.76.173] (port=33150 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mythj-0006P7-Lh
	for grub-devel@gnu.org; Fri, 16 Oct 2009 16:47:15 -0400
Received: from mail-px0-f191.google.com ([209.85.216.191]:60523)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mythj-0002qx-8m
	for grub-devel@gnu.org; Fri, 16 Oct 2009 16:47:15 -0400
Received: by pxi29 with SMTP id 29so1901120pxi.14
	for <grub-devel@gnu.org>; Fri, 16 Oct 2009 13:47:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=Co+srb8QE+bWXPmHRG07XjGs+/mNsFlbkMImzDMrKRI=;
	b=a1GUVBCetEq2YcA4iZbLJNOYKIzrW30EU28QhVg4tJXUMiXTx+dR4wlNWxIQdFGBbe
	UgOUVWmUR1XpIT9u6H/mpJgApFqWbF0+9xzbqqxrWXckwCO0y3qoJYXOCx9+bAuqsukj
	kgstxqBiJ5DUDwVjm6ClLtAdbApUKLMh5zUDA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=mNxBNynShFvY7SuKYu12z2KgrItGoRgTP+oDKD7FacBeR1xKzSWV3ZBuf8M24qlZum
	ctfKDiexI85CGRILOB6Ol3/Jq9KLGgthjV0lzmSQOX0WoIes68IfwcLwlnm4/zfD9b/M
	e4uhD+5DNHFXRclFF52C6oKYayOjB7drNBgrs=
MIME-Version: 1.0
Received: by 10.140.141.2 with SMTP id o2mr147956rvd.101.1255726034307; Fri, 
	16 Oct 2009 13:47:14 -0700 (PDT)
In-Reply-To: <a5d587fb0910110303h6852f332r4c80d0ce3d54948f@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0910091027k3744e2e7wd6944b9c10197614@mail.gmail.com>
	<ca0f59980910091132q5df64f9clcbd3f8aa3d709d34@mail.gmail.com>
	<a5d587fb0910091341v1b1f96ddwa4b6262972a16e8e@mail.gmail.com>
	<ca0f59980910092043u6cf7568dl37129a7bd58b0c33@mail.gmail.com>
	<a5d587fb0910100422p1b6e9d4bh7a8f2de181726b32@mail.gmail.com>
	<ca0f59980910101221o79b203f8o792c2b4c31e63c5f@mail.gmail.com>
	<a5d587fb0910101554v4475265le2a45465b5b9fa5d@mail.gmail.com>
	<ca0f59980910102058q367db508vb4f7b0454d3b90a@mail.gmail.com>
	<a5d587fb0910110303h6852f332r4c80d0ce3d54948f@mail.gmail.com>
Date: Sat, 17 Oct 2009 04:47:14 +0800
Message-ID: <ca0f59980910161347s34dc14c7g7f66d118bf777844@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Fri, 16 Oct 2009 20:47:20 -0000

Hi,

Update:

Optimize update algorithm for term widget, now it should only update
the necessary regions.

Fix prompt handling in term, you can't use backspace to erase prompt
or use left to move before it, home would jump to position after the
prompt.

BTW, menu branch has been merged with master, new code would push to
the master branch directly.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


