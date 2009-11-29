Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NEhot-0001CE-Ly
	for mharc-grub-devel@gnu.org; Sun, 29 Nov 2009 06:20:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NEhop-0001AU-EE
	for grub-devel@gnu.org; Sun, 29 Nov 2009 06:19:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NEhon-000193-Ix
	for grub-devel@gnu.org; Sun, 29 Nov 2009 06:19:54 -0500
Received: from [199.232.76.173] (port=37613 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NEhom-00018O-Mq
	for grub-devel@gnu.org; Sun, 29 Nov 2009 06:19:52 -0500
Received: from fg-out-1718.google.com ([72.14.220.157]:26368)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NEhom-0004Cw-95
	for grub-devel@gnu.org; Sun, 29 Nov 2009 06:19:52 -0500
Received: by fg-out-1718.google.com with SMTP id l26so852849fgb.12
	for <grub-devel@gnu.org>; Sun, 29 Nov 2009 03:19:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=ULAusOozOY/O7jIP9fjTKDsfK8StfLazl9jLJ7r/u/c=;
	b=mvL7++IwWlOD5HnynFsWFJPegPy/Mt8VzWZKW5YUOyhfHDbh72t9kyAXSmirZW9RkT
	irKhhxdNoIMVMFXOS0Utq9kDK3BNa2o2Xquh9g88T4ADNP/wulMVAYlMx8qFXFzssIJQ
	+xC6sk8aX4UcGiEyc0iyA1s0+aQ3coYCsk0c4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=H9szW6MUHgAljVFpBwsdsEyQeTU3DbNiHBEgV61D3G0qccYwa58GzheuJJ9coVL/GL
	pz8fY17CB8nwbcfV1A8l9pSUZmAheQE7d1xRILMUY07btbOBfaQOJMhspAO0p2rxp/1B
	cEyWvd72Lzt0p5dRXXhasPzjDUifkq7AAMUns=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.196.81 with SMTP id u17mr305094hbi.165.1259493589119; Sun, 
	29 Nov 2009 03:19:49 -0800 (PST)
In-Reply-To: <4B11A7A8.9010404@gmail.com>
References: <4B0E062F.6000000@gmail.com> <1259226689.2847.3.camel@fz.local> 
	<4B0E9E51.4090803@gmail.com>
	<a5d587fb0911261414w45e90eacsd9dbf8241920a3a4@mail.gmail.com> 
	<4B0F21C8.3@gmail.com>
	<a5d587fb0911270142jb327bf6r2c4e9d1fb0b933e3@mail.gmail.com> 
	<4B108113.5010407@gmail.com>
	<a5d587fb0911281353s5f319a24kd873f3aec71cebe3@mail.gmail.com> 
	<4B11A7A8.9010404@gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Sun, 29 Nov 2009 12:19:29 +0100
X-Google-Sender-Auth: 393e331c1345cacf
Message-ID: <a5d587fb0911290319g479a63b1kf9d560185ccff25a@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: fonts for gfxmenu, help needed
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
X-List-Received-Date: Sun, 29 Nov 2009 11:19:55 -0000

2009/11/28 Qianqian Fang <fangqq@gmail.com>:
> Michal Suchanek wrote:
>>
>> Given the 1-bit bitmap limitation most glyphs look pretty good but the
>> =E7=81=B1 glyph just above the UmingCN title in the taskbar is particula=
rly
>> ugly. Is this an expected limitation of this rendering method that
>> some glyphs simply turn out ugly or is this a bug in the font?
>>
>
> ok, now I see which glyph you were talking about. No, to me,
> "=E7=81=B1" is not particularly ugly. It has comparable quality
> to others. They are definitely sub-optimal compared with
> the manually hinted bitmaps, but they are usable for this size.

It's good enough to read the character but if I designed a theme with
this character in some large caption I would immediately start looking
for a font that has a decent glyph for this character. It's far from
nice to look at.

Thanks

Michal


