Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MwHrK-0003Gq-KW
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2009 11:58:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MwHrI-0003Gd-GI
	for grub-devel@gnu.org; Fri, 09 Oct 2009 11:58:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MwHrD-0003Fp-JW
	for grub-devel@gnu.org; Fri, 09 Oct 2009 11:58:19 -0400
Received: from [199.232.76.173] (port=33044 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MwHrD-0003Fm-CA
	for grub-devel@gnu.org; Fri, 09 Oct 2009 11:58:15 -0400
Received: from mail-pz0-f181.google.com ([209.85.222.181]:51248)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MwHrC-0004QY-Ew
	for grub-devel@gnu.org; Fri, 09 Oct 2009 11:58:14 -0400
Received: by pzk11 with SMTP id 11so5231456pzk.14
	for <grub-devel@gnu.org>; Fri, 09 Oct 2009 08:58:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=2KqfxH0lzqBriHocCdCLH013CICp+Y73Nz6F8GqQJ/g=;
	b=jjaw/IrIQTh+RVYD3fQQ3RlYU+UFLxWdrVSsiABxdqxKVjvbTBf+RI9w7CTt3ShSKE
	1eDVwZUbnHiDaZ4Gghw5iCQeKcuaqBfOD8vnVpekFLbh5Rp3UlqVpgz8hhLzqXEPlyLK
	q2JptnWbCW+1QsP78ti/bq07hsuqnDRhYJNhY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=f8RQuu2TYCv+SWFy5k5QuW8UEwTyfV4OOB5eLihlZ6W5s5Bw9Xe3eXPEGeLtCZbLWh
	bpjAX8LJGhJw/2unjsH6oHI7pyFsvwmiMvypXJm2Uhlig4++oa39sEM5EyY1TEp3Mcjv
	yx7XHHTxfdbUdycO/KL9HvhslzztvzZ6owHKw=
MIME-Version: 1.0
Received: by 10.141.43.9 with SMTP id v9mr261452rvj.75.1255103893438; Fri, 09 
	Oct 2009 08:58:13 -0700 (PDT)
In-Reply-To: <ca0f59980910090754n5dee715cxc6fa90c483ce49bb@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910072221r73db3b7dq5a91c08a0e1b7fe0@mail.gmail.com>
	<a5d587fb0910080426x767345cdtdc4d6ec37e0a9ae9@mail.gmail.com>
	<ca0f59980910080626o30578ba8v319344963107dbfb@mail.gmail.com>
	<a5d587fb0910081434s17144c62p258e1aa5cb1b06ee@mail.gmail.com>
	<ca0f59980910082045y5d955d28j7b0088bc23b119a1@mail.gmail.com>
	<a5d587fb0910090452s436070bamae9da3f8afdbcf3b@mail.gmail.com>
	<ca0f59980910090548o16dd337cjf6b50212fa1e36e@mail.gmail.com>
	<a5d587fb0910090720p51839490j69145593a02e55d2@mail.gmail.com>
	<ca0f59980910090754n5dee715cxc6fa90c483ce49bb@mail.gmail.com>
Date: Fri, 9 Oct 2009 23:58:13 +0800
Message-ID: <ca0f59980910090858l20a3f410x4bc9bc62ee5ce55e@mail.gmail.com>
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
X-List-Received-Date: Fri, 09 Oct 2009 15:58:20 -0000

Hi,

Update:

Change extend property, now it should be set in the children widget,
for example, to draw a toolbar:

screen {
  direction = bottom_to_top

  panel { class = frame }

  panel {
    direction = left_to_right
    extend = 1

    panel { extend = 1 class = frame }
    panel { extend = 1 class = frame }
  }
}

You can also use valign/halign to adjust the position of children
widget, default value is extend.

Replace border_width/border_height with
border_left/border_right/border_top/border_bottom. To set all borders
to the same size, use border_size. You can also use border_size to set
a default value and then overwrite some of the borders using
border_left/border_right/border_top/border_bottom.

Add margin_size and padding_size, the usage is very similar to border_*.

Rename style property to class.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


