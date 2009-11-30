Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NF2oB-0001UB-Tx
	for mharc-grub-devel@gnu.org; Mon, 30 Nov 2009 04:44:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NF2o9-0001Su-Pc
	for grub-devel@gnu.org; Mon, 30 Nov 2009 04:44:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NF2o7-0001RV-On
	for grub-devel@gnu.org; Mon, 30 Nov 2009 04:44:36 -0500
Received: from [199.232.76.173] (port=46044 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NF2o7-0001RH-JC
	for grub-devel@gnu.org; Mon, 30 Nov 2009 04:44:35 -0500
Received: from fg-out-1718.google.com ([72.14.220.153]:61095)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NF2o6-0007mV-R9
	for grub-devel@gnu.org; Mon, 30 Nov 2009 04:44:35 -0500
Received: by fg-out-1718.google.com with SMTP id e21so680937fga.12
	for <grub-devel@gnu.org>; Mon, 30 Nov 2009 01:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=CieLsTxAjxPDAXa8oHmxxYDTke6ps+a3RxLqDb9omIs=;
	b=j+zm+8zDb2so+3NJGwPT1xMFlqT1LnI1s0YQ+0SFSBiikXJ5OtUUVK79uD022HKjr2
	kK3l4gRHeMiebNXPUiuSswkklvqWk4QNqVmvkW0XVfUw8gG2T8JXYzPNnJjq4Vl7MDzL
	PM4ZelRW02YFN4Wx20zgrYHPxq4MAS0nqgMdo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=S+xXp7APSb9Im2jZx8J6Gm22WPLc72v9FKK8EOXlH0vcp1+eRC1pQ6PFDxpjQy5hRy
	dcGT2IqpmrrNPVOpe7lt5xzNGnNPpPsHIIK5I4VlSuDzAAIbY4QSYSRQpqO05zUXEx7r
	XRbyUw5AcyVUljNl+ghMQnCn3Mb9BtshZycaQ=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.145.148 with SMTP id s20mr361209hba.142.1259574273103; 
	Mon, 30 Nov 2009 01:44:33 -0800 (PST)
In-Reply-To: <4B129DE3.6010009@gmail.com>
References: <4B0E062F.6000000@gmail.com> <4B0E9E51.4090803@gmail.com> 
	<a5d587fb0911261414w45e90eacsd9dbf8241920a3a4@mail.gmail.com> 
	<4B0F21C8.3@gmail.com>
	<a5d587fb0911270142jb327bf6r2c4e9d1fb0b933e3@mail.gmail.com> 
	<4B108113.5010407@gmail.com>
	<a5d587fb0911281353s5f319a24kd873f3aec71cebe3@mail.gmail.com> 
	<4B11A7A8.9010404@gmail.com>
	<a5d587fb0911290319g479a63b1kf9d560185ccff25a@mail.gmail.com> 
	<4B129DE3.6010009@gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Mon, 30 Nov 2009 10:44:13 +0100
X-Google-Sender-Auth: 5025eb07085e9e60
Message-ID: <a5d587fb0911300144w3b7a2db6sd25f24611f97514b@mail.gmail.com>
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
X-List-Received-Date: Mon, 30 Nov 2009 09:44:38 -0000

2009/11/29 Qianqian Fang <fangqq@gmail.com>:
> Michal Suchanek wrote:
>>
>> It's good enough to read the character but if I designed a theme with
>> this character in some large caption I would immediately start looking
>> for a font that has a decent glyph for this character. It's far from
>> nice to look at.
>>
>
> I was talking about "rasterization quality", do you mean
> the aesthetics of the glyph topology/structure?

Aestetics is relative but uniform stroke width is not.

>
> However, I am pretty sure you don't need to worry about
> "=E7=81=B1" because it is an extremely rarely used character and
> was only used in ancient literatures. As a matter of fact,
> in the over 20,000 Han char. included in the fonts I mentioned,
> the top 3,000~4,000 covers 99.6% of the use in modern Chinese [1].
>

Yes, I suspected it would not be a common character, my character
table does not list a meaning for it.

However, similar issue can be seen with the =E5=88=80 character in the
microhei_24px and microhei_32px rasterization. In fact, the stroke
width is almost inverted in these two rasterizations although they are
supposedly the same font.

Thanks

Michal


