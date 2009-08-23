Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfLkw-0006rT-NP
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 18:41:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfLku-0006oV-I2
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:41:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfLkp-0006hi-HW
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:41:44 -0400
Received: from [199.232.76.173] (port=35686 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfLkp-0006hW-CE
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:41:39 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:64881)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfLkp-0006XM-0z
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:41:39 -0400
Received: by ewy7 with SMTP id 7so1970737ewy.31
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 15:41:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=bl0vxluDE6ZMUD+6p8MxBRXRdcrZBzmPNHfAYF8q/9U=;
	b=YfQkhPPulZsDKuA9hM1JQnk3JUwPrl4Scfcq9EFpJDtC+GlOrZizyj2U6668nge/Zg
	a5Kc0m3r1SLFmV3k5XO3pQI/DscsAeqvRh0XOfEY4hw5U+ES9x7Tl9jOK/0dSmlQteLM
	ZkACBvpEZx/5n1wwKnZwdMV5c4jBOtMcW4rKM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=X1W/Uwax3cQN8WS6qgpHggFils+oGM0O+lMFmbvs8BYMGbxbi1zos0eD1dbSf9EkbK
	l3ivFsm5UuXs7dkPFw0SKXeC40zz4WmKTCyZtPw7hDf80Se7zpM37I/xB3Iu6rYxK3PF
	2vcJgEdz6JsyAKu05U1t9UA/Q0mlosesb0Keg=
MIME-Version: 1.0
Received: by 10.211.199.19 with SMTP id b19mr4281131ebq.92.1251067298276; Sun, 
	23 Aug 2009 15:41:38 -0700 (PDT)
In-Reply-To: <20090823222745.GA25665@thorin>
References: <20090812153520.GA11691@riva.ucam.org>
	<20090823222745.GA25665@thorin>
Date: Mon, 24 Aug 2009 00:41:38 +0200
Message-ID: <d7ead6de0908231541m4fd95cf2t4cf80b4d9b83a0c6@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Detect key modifier status in 'sleep --interruptible'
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
X-List-Received-Date: Sun, 23 Aug 2009 22:41:44 -0000

On Mon, Aug 24, 2009 at 12:27 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Wed, Aug 12, 2009 at 04:35:21PM +0100, Colin Watson wrote:
>> +static int
>> +grub_at_keyboard_keystatus (void)
>> +{
>> + =A0/* FIXME: I don't know if getting key modifier status is possible w=
ithout
>> + =A0 * BIOS help. =A0*/
>> + =A0return 0;
>> +}
>> +
>
> What we do in these cases is leave the function pointer undefined, which
> means NULL value (and check this in the caller of course).
>
> But in at_keyboard it's definitely possible (check how we handle e.g. CTR=
L
> or SHIFT keys).
>
Exactly what I meant
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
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

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


