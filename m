Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O1NLr-00080f-Rn
	for mharc-grub-devel@gnu.org; Mon, 12 Apr 2010 13:23:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O1NLq-0007zB-8U
	for grub-devel@gnu.org; Mon, 12 Apr 2010 13:23:10 -0400
Received: from [140.186.70.92] (port=59047 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O1NLo-0007y2-Ok
	for grub-devel@gnu.org; Mon, 12 Apr 2010 13:23:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1O1NLi-0007DN-UP
	for grub-devel@gnu.org; Mon, 12 Apr 2010 13:23:08 -0400
Received: from mail-qy0-f194.google.com ([209.85.221.194]:53799)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1O1NLi-0007Cz-QG
	for grub-devel@gnu.org; Mon, 12 Apr 2010 13:23:02 -0400
Received: by qyk32 with SMTP id 32so5687849qyk.12
	for <grub-devel@gnu.org>; Mon, 12 Apr 2010 10:23:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:received:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=dSQ0uA9S1m3m5ooyCImL2nYLv+GKDexuuPSpdUTHpnI=;
	b=vuxQVIGhgjJYLCTgBTxV83URSRTFXcFaZ9gne+2Rcweic/i9YYUTvPSgunLWvExqoE
	Jri7Eer6l4KNytz4drNMK41KwBdzHdxDs95Ps21KsH4BBubGWsEHY4tZYh03eVKnEN2a
	D15B9VgVbT824mXG2MxUDXnZ/wDFscRmPMI+I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=P8QtXcTtkOiZw4RfX8IDuMAwWRpTUS+ej+Yv0YwHaW51X2cDs7Mqf6cuanzruPXlSp
	ABOkgIvCnr8t1vrwuuhSAibk6fmJxRi0TJEgsvrYQRcLjQei083QO8uYJQlNz9sMurlv
	MtU7sJqtM37QVh76BDNjCXno9OZXZdb9/ttLk=
MIME-Version: 1.0
Received: by 10.224.45.71 with HTTP; Mon, 12 Apr 2010 10:23:01 -0700 (PDT)
In-Reply-To: <20100412000906.GG11833@riva.ucam.org>
References: <20100410211015.GA26131@pina.cat>
	<20100412000906.GG11833@riva.ucam.org>
Date: Mon, 12 Apr 2010 12:23:01 -0500
Received: by 10.224.102.18 with SMTP id e18mr1548338qao.172.1271092981231; 
	Mon, 12 Apr 2010 10:23:01 -0700 (PDT)
Message-ID: <w2y2e59e6971004121023z6751c40bl89612aa5105eb0a3@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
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
X-List-Received-Date: Mon, 12 Apr 2010 17:23:10 -0000

On Sun, Apr 11, 2010 at 7:09 PM, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Sat, Apr 10, 2010 at 10:10:15PM +0100, Carles Pina i Estany wrote:
>> Last weekend, the Asturian team found a bug in Grub. Thanks for the
>> debugging. The string that appears in grub.cfg for "Loading the initram"
>> in Asturian is "Cargando'l discu RAM inicial...". So grub.cfg looks
>> like:
>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 echo =C2=A0 =C2=A0Cargando'l discu RAM inici=
al...
>>
>> This is syntactically invalid because the character "'".
>>
>> Easy work around: generate the line like:
>> =C2=A0 =C2=A0 =C2=A0 echo =C2=A0 =C2=A0"Cargando'l discu RAM inicial..."
>>
>> New problem: in some language, this string could have a double quote
>> inside.
>>
>> New solution: escape the double quotes strings when they are used in
>> gettext and always use these strings with double quotes.
>>
>> See the attached patch.
>>
>> I'm not convinced of the patch, does anybody has a cleaner idea/patch?
>
> This doesn't cover everything - you've just moved the goalposts a bit.
> Here's the relevant bit of the lexer:
>
> <SQUOTE>{
> =C2=A0\' =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0yy_pop_stat=
e (yyscanner);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ARG (GRUB_S=
CRIPT_ARG_TYPE_SQSTR);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}
> =C2=A0[^\']+ =C2=A0 =C2=A0 =C2=A0 =C2=A0{ COPY (yytext, yyleng); }
> }
>
> <DQUOTE>{
> =C2=A0\" =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0yy_pop_stat=
e (yyscanner);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ARG (GRUB_S=
CRIPT_ARG_TYPE_DQSTR);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}
> =C2=A0\$ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0yy_push_sta=
te (VAR, yyscanner);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ARG (GRUB_S=
CRIPT_ARG_TYPE_DQSTR);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}
> =C2=A0\\\\ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{ COPY ("\\", 1); }
> =C2=A0\\\" =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{ COPY ("\"", 1); }
> =C2=A0\\\n =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{ /* ignore */ }
> =C2=A0[^\"$\\\n]+ =C2=A0 { COPY (yytext, yyleng); }
> =C2=A0(.|\n) =C2=A0 =C2=A0 =C2=A0 =C2=A0{ COPY (yytext, yyleng); }
> }
>
> In other words, only ' is special (as a terminator) when reading a
> single-quoted string, and the sequences " $ \\ \" \n are special inside
> a double-quoted string. =C2=A0(Incidentally, I think there's another bug
> here; if $ is special, \$ should be special as well.)
>
> Given this, wouldn't you be better off using single-quotes instead?
> You'd then end up with:
>
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo =C2=A0 =C2=A0'Cargando'\''l discu =
RAM inicial...'
>
> ... where the construction used to escape ' is "close quotes, literal ',
> reopen quotes". =C2=A0(Tested in grub-emu.)
>
>> +gettext_escape_double_quotes ()
>> +{
>> + =C2=A0echo -n $(gettext $@) | sed 's/\"/\\\"/'
>> +}
>
> This is underquoted, and in any case the 'echo -n' is redundant since
> gettext itself already writes to standard output and $() substitution
> strips trailing newlines. =C2=A0$@ requires special treatment, and that s=
ed
> s/// command needs /g. =C2=A0With my suggestion, I'd recommend:
>
> =C2=A0gettext_quoted () {
> =C2=A0 =C2=A0gettext "$@" | sed "s/'/'\\\\''/g"
> =C2=A0}

I haven't tried it myself, but you just said the newline is stripped
by $() and then took out the $(), seems like the newline would be
present again.


>
> ... and then make sure it's enclosed in '' rather than "" wherever it's
> used (or modify the sed to put single-quotes at the start and end, if
> that works out neater).
>
> --
> Colin Watson =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [=
cjwatson@ubuntu.com]
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


