Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O1Mwq-0007ki-8K
	for mharc-grub-devel@gnu.org; Mon, 12 Apr 2010 12:57:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O1Mwn-0007jN-Q7
	for grub-devel@gnu.org; Mon, 12 Apr 2010 12:57:17 -0400
Received: from [140.186.70.92] (port=59925 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O1Mwl-0007fo-OW
	for grub-devel@gnu.org; Mon, 12 Apr 2010 12:57:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1O1Mwh-0001OZ-1P
	for grub-devel@gnu.org; Mon, 12 Apr 2010 12:57:11 -0400
Received: from mail-pz0-f198.google.com ([209.85.222.198]:47697)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1O1Mwg-0001OP-S5
	for grub-devel@gnu.org; Mon, 12 Apr 2010 12:57:10 -0400
Received: by pzk36 with SMTP id 36so4469128pzk.24
	for <grub-devel@gnu.org>; Mon, 12 Apr 2010 09:57:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:received:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=3qH/i77SB4mNRvX/vjUxW9dh5bOiFKyIcFOr/WbZMtY=;
	b=QaBjY/9LTbV/PodIvRZT1mdlvkflUayopLZ8QhbwFcOKmmwfLubSLcAaZ+2dWKhLAI
	2d8IMLcyXwv+8/25YiYhCH7wms8oEoU+4wujzZRGRdoCbe+Ya4Ggo3uA98ObWqva2k5O
	QS6MmvzgcgKET1T2jekhXqz3htb4h/dJp/QT4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=K9J6GzAOoyHmz6v9Rc9HT2VPTaJjjnjLJ9oXBZeCnlW4Ft5dJDhZcY/MqqWAd4YfMk
	OswvwtI4iyR9lG7dD6u0/AUK7OOWCDWr7gX+1w+mLM6JxvCVyPLbrTwEJKtov3Vqri0i
	jEgnqbP57ljoJ56sXF2iOSAhfP3aCUp6s2w+Y=
MIME-Version: 1.0
Received: by 10.142.186.8 with HTTP; Mon, 12 Apr 2010 09:49:20 -0700 (PDT)
In-Reply-To: <20100412000906.GG11833@riva.ucam.org>
References: <20100410211015.GA26131@pina.cat>
	<20100412000906.GG11833@riva.ucam.org>
Date: Mon, 12 Apr 2010 22:19:20 +0530
Received: by 10.142.4.16 with SMTP id 16mr1876750wfd.133.1271090960631; Mon, 
	12 Apr 2010 09:49:20 -0700 (PDT)
Message-ID: <y2jd019d53c1004120949keebac3b1if422251578736821@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: marcos@softastur.org, malditoastur@gmail.com
Subject: Re: escape strings in grub.cfg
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
X-List-Received-Date: Mon, 12 Apr 2010 16:57:18 -0000

On Mon, Apr 12, 2010 at 5:39 AM, Colin Watson <cjwatson@ubuntu.com> wrote:
>
> In other words, only ' is special (as a terminator) when reading a
> single-quoted string, and the sequences " $ \\ \" \n are special inside
> a double-quoted string. =A0(Incidentally, I think there's another bug
> here; if $ is special, \$ should be special as well.)
>


Nice catch!  There is indeed a bug.  We cannot escape $ in dquote
strings currently, this needs to be fixed.




--=20
bvk.chaitanya


