Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MgRuF-0002wk-6X
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2009 19:27:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MgRuD-0002wd-19
	for grub-devel@gnu.org; Wed, 26 Aug 2009 19:27:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MgRu8-0002wN-Iw
	for grub-devel@gnu.org; Wed, 26 Aug 2009 19:27:52 -0400
Received: from [199.232.76.173] (port=39291 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MgRu8-0002wK-Dc
	for grub-devel@gnu.org; Wed, 26 Aug 2009 19:27:48 -0400
Received: from mail-iw0-f185.google.com ([209.85.223.185]:65135)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <j.auricchio@gmail.com>) id 1MgRu8-0006PT-3n
	for grub-devel@gnu.org; Wed, 26 Aug 2009 19:27:48 -0400
Received: by iwn15 with SMTP id 15so415050iwn.14
	for <grub-devel@gnu.org>; Wed, 26 Aug 2009 16:27:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=sdPX57f3JDgvWcg/IyTRNvwTeXfpDnqU3197BB/eNZg=;
	b=wyTMGEh4A8axPgZrraUnZcVWEctSm/ImGg83AWrzNnnSlSGX4qt8rzqtY51Ua0UZu4
	D7JtUVLn+xESpllfrai/Ll3WDc0NpSUT3bed3cKrzh51TT8Bs/zX0BWDsI+lpuIv6lls
	TqNTOXOV2q26C5Yif5ntEoRV4Jm9K1hs+qH7E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=A6VNTBIP/Jv4XpN78w39LoYYC0TcsGVYQHD2ThpQk3zE77BPkSxJVtFLwe0yidAvcO
	v5ApTQ7iFR+hnkw3nNDyHrSZy1NQgNMaYlZPYbpbNyfXNpdeBmu8EHuFCLujj0Y3iP43
	GMaMH/gUUaEzxmSb0RfaB0G5OjXSph5opveH8=
MIME-Version: 1.0
Sender: j.auricchio@gmail.com
Received: by 10.231.10.137 with SMTP id p9mr4998698ibp.52.1251329267030; Wed, 
	26 Aug 2009 16:27:47 -0700 (PDT)
In-Reply-To: <20090826003131.GC25183@thorin>
References: <d7ead6de0908241222p3e61a83bg5f4cff7e57f26f25@mail.gmail.com>
	<d7ead6de0908241223g54a60ab9yf32d6319db24db7f@mail.gmail.com>
	<20090826003131.GC25183@thorin>
Date: Wed, 26 Aug 2009 16:27:47 -0700
X-Google-Sender-Auth: a58e773a2458847c
Message-ID: <793523500908261627o2f8e8c42g6d3b3f97c3983d5b@mail.gmail.com>
From: Joe Auricchio <jauricchio@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] UTF-8 to UTF-16 transformation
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
X-List-Received-Date: Wed, 26 Aug 2009 23:27:53 -0000

On Tue, Aug 25, 2009 at 17:31, Robert Millan<rmh@aybabtu.com> wrote:

> GNU libc has "iconv" command and "iconv_*" facilities for charset conversion,
> how about iconv.mod for consistency?

My 2 cents is: that might be confusing. At least, if I saw iconv.mod,
I would assume it was really GNU libc's iconv library.

char_conv.mod?
charset_conv.mod?
charset.mod?


