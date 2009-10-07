Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mvdp3-0006ub-HB
	for mharc-grub-devel@gnu.org; Wed, 07 Oct 2009 17:13:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mvdp2-0006rg-38
	for grub-devel@gnu.org; Wed, 07 Oct 2009 17:13:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mvdox-0006jJ-5h
	for grub-devel@gnu.org; Wed, 07 Oct 2009 17:13:19 -0400
Received: from [199.232.76.173] (port=53002 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mvdow-0006iz-V8
	for grub-devel@gnu.org; Wed, 07 Oct 2009 17:13:15 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:64799)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mvdow-0007Ez-0P
	for grub-devel@gnu.org; Wed, 07 Oct 2009 17:13:14 -0400
Received: by fxm1 with SMTP id 1so4624219fxm.31
	for <grub-devel@gnu.org>; Wed, 07 Oct 2009 14:13:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=UgvYNcgSL+08m6r59wi5WKzIRIA1rJxoc7n+mtyNxxk=;
	b=v9SLfF7auMscobwuTQEyZvTf4a3DrBVe9d8cjQWxAFno0xgAH+O8gXs3BR75q49ik7
	lg/lfysK1jqTbmWHPJU2OYLnRGd49RMEZb9pvMfe2INieLh4wA+8opqvxDF8jF2NaX5v
	El72MTSXMTgGAfVFwbZxwxIQ7th1xXcyyn70Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=R6iHTiV/grsKWZQZ/CSW/g4f7SzJZuPwLfnhXpYKzhReD7h22WDpdVL+mqqX4HvYn8
	LhAvbrduZOW3AzunSUkPwZUR60KcfwFn0ijHLd6eloZcNPgjQtkXp50zsc0Ipp2BuyHc
	7A7XOtLtYPtQ/GvH9DO825bRXLO3/I6jd2DQ0=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.12.35 with SMTP id 35mr402355fgl.20.1254949993274; Wed, 07 
	Oct 2009 14:13:13 -0700 (PDT)
In-Reply-To: <a5d587fb0910070605n2257a457xb5babfafde8c6a6c@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0910060446p3f0feac3raf84da6ce1957b33@mail.gmail.com>
	<ca0f59980910060614p51e4b9a8x6b58e22c4284cbb9@mail.gmail.com>
	<a5d587fb0910060818i42757528w73f47d3f8bacce20@mail.gmail.com>
	<ca0f59980910060935y29d585bexbb8658c3dede66f5@mail.gmail.com>
	<a5d587fb0910061516p26f52c36s422622430b23080f@mail.gmail.com>
	<ca0f59980910062305o172369f6y62850882d28d2d85@mail.gmail.com>
	<a5d587fb0910070154o4f91a7efl23b036bb53e561e2@mail.gmail.com>
	<ca0f59980910070357w3fe3814ek2713d153e26d996d@mail.gmail.com>
	<a5d587fb0910070605n2257a457xb5babfafde8c6a6c@mail.gmail.com>
Date: Wed, 7 Oct 2009 23:13:13 +0200
X-Google-Sender-Auth: 9d45ff4bca40a630
Message-ID: <a5d587fb0910071413j36500d19h2e222f25d7edd92c@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=00c09ffb56b88f5f9804755ed0d8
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
X-List-Received-Date: Wed, 07 Oct 2009 21:13:20 -0000

--00c09ffb56b88f5f9804755ed0d8
Content-Type: text/plain; charset=UTF-8

2009/10/7 Michal Suchanek <hramrach@centrum.cz>:
> 2009/10/7 Bean <bean123ch@gmail.com>:
>> On Wed, Oct 7, 2009 at 4:54 PM, Michal Suchanek <hramrach@centrum.cz> wrote:
>>> This might make switching the direction of a panel more difficult but
>>> there may be other issues. Either way the method with margin does not
>>> work either.
>>
>> Hi,
>>
>> The latest version should work now, although there is a small issue,
>> the margin_*, padding_* property only works for panel widget for now,
>> so you should replace padding_* of the term with margin_* of parent
>> panel.

I tired the latest code and there is still some alignment issue.

In graphics mode the top and bottom part of border is missing.

The problem with zero width panels is fixed but a layout with a
"toolbar" does not really work for me.

Thanks

Michal

--00c09ffb56b88f5f9804755ed0d8
Content-Type: text/plain; charset=US-ASCII; name="term.txt"
Content-Disposition: attachment; filename="term.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g0ikqgdr1

c2NyZWVuIHsNCiAgICBiYWNrZ3JvdW5kID0gIi9tZW51L2JhY2sucG5nLCxibHVlIg0KICAgICAg
ZGlyZWN0aW9uID0gYm90dG9tX3RvX3RvcA0KICAgICAgcGFuZWwgew0KICAgICAgICAgIGhlaWdo
dCA9IDFjDQoNCiAgICAgICAgICAgIHRvcF9sZWZ0ID0gIiwsY3lhbi9ibHVlLCMweDI1MEY6LCxs
aWdodC1ncmF5L2JsdWUsIzB4MjU1NCINCiAgICAgICAgICAgIHRvcCA9ICIsdGlsaW5nLGN5YW4v
Ymx1ZSwjMHgyNTAxOiwsbGlnaHQtZ3JheS9ibHVlLCMweDI1NTAiDQogICAgICAgICAgICB0b3Bf
cmlnaHQgPSAiLCxjeWFuL2JsdWUsIzB4MjUxMzosLGxpZ2h0LWdyYXkvYmx1ZSwjMHgyNTU3Ig0K
ICAgICAgICAgICAgbGVmdCA9ICIsdGlsaW5nLGN5YW4vYmx1ZSwjMHgyNTAzOiwsbGlnaHQtZ3Jh
eS9ibHVlLCMweDI1NTEiDQogICAgICAgICAgICByaWdodCA9ICIsdGlsaW5nLGN5YW4vYmx1ZSwj
MHgyNTAzOiwsbGlnaHQtZ3JheS9ibHVlLCMweDI1NTEiDQogICAgICAgICAgICBib3R0b21fbGVm
dCA9ICIsLGN5YW4vYmx1ZSwjMHgyNTE3OiwsbGlnaHQtZ3JheS9ibHVlLCMweDI1NUEiDQogICAg
ICAgICAgICBib3R0b20gPSAiLHRpbGluZyxjeWFuL2JsdWUsIzB4MjUwMTosLGxpZ2h0LWdyYXkv
Ymx1ZSwjMHgyNTUwIg0KICAgICAgICAgICAgYm90dG9tX3JpZ2h0ID0gIix0aWxpbmcsY3lhbi9i
bHVlLCMweDI1MUI6LCxsaWdodC1ncmF5L2JsdWUsIzB4MjU1RCINCiAgICAgIH0NCiAgICBwYW5l
bCB7DQogICAgICAgIGRpcmVjdGlvbiA9IGxlZnRfdG9fcmlnaHQNCiAgICAgICAgICBwb3NpdGlv
biA9IGNlbnRlcg0KICAgICAgICAgIHZhbGlnbiA9IGV4dGVuZA0KICAgICAgICAgIGhhbGlnbiA9
IGV4dGVuZA0KDQogICAgICAgICAgcGFuZWwgew0KICAgICAgICAgICAgICB2YWxpZ24gPSBleHRl
bmQNCiAgICAgICAgICAgICAgICBoYWxpZ24gPSBleHRlbmQNCg0KICAgICAgICAgICAgICAgIHRv
cF9sZWZ0ID0gIiwsY3lhbi9ibHVlLCMweDI1MEY6LCxsaWdodC1ncmF5L2JsdWUsIzB4MjU1NCIN
CiAgICAgICAgICAgICAgICB0b3AgPSAiLHRpbGluZyxjeWFuL2JsdWUsIzB4MjUwMTosLGxpZ2h0
LWdyYXkvYmx1ZSwjMHgyNTUwIg0KICAgICAgICAgICAgICAgIHRvcF9yaWdodCA9ICIsLGN5YW4v
Ymx1ZSwjMHgyNTEzOiwsbGlnaHQtZ3JheS9ibHVlLCMweDI1NTciDQogICAgICAgICAgICAgICAg
bGVmdCA9ICIsdGlsaW5nLGN5YW4vYmx1ZSwjMHgyNTAzOiwsbGlnaHQtZ3JheS9ibHVlLCMweDI1
NTEiDQogICAgICAgICAgICAgICAgcmlnaHQgPSAiLHRpbGluZyxjeWFuL2JsdWUsIzB4MjUwMzos
LGxpZ2h0LWdyYXkvYmx1ZSwjMHgyNTUxIg0KICAgICAgICAgICAgICAgIGJvdHRvbV9sZWZ0ID0g
IiwsY3lhbi9ibHVlLCMweDI1MTc6LCxsaWdodC1ncmF5L2JsdWUsIzB4MjU1QSINCiAgICAgICAg
ICAgICAgICBib3R0b20gPSAiLHRpbGluZyxjeWFuL2JsdWUsIzB4MjUwMTosLGxpZ2h0LWdyYXkv
Ymx1ZSwjMHgyNTUwIg0KICAgICAgICAgICAgICAgIGJvdHRvbV9yaWdodCA9ICIsdGlsaW5nLGN5
YW4vYmx1ZSwjMHgyNTFCOiwsbGlnaHQtZ3JheS9ibHVlLCMweDI1NUQiDQogICAgICAgICAgICAg
ICAgcGFkZGluZ190b3AgPSA4LzANCiAgICAgICAgICAgICAgICBwYWRkaW5nX2JvdHRvbSA9IDgv
MA0KICAgICAgICAgICAgICAgIHBhZGRpbmdfbGVmdCA9IDgvMQ0KICAgICAgICAgICAgICAgIHBh
ZGRpbmdfcmlnaHQgPSA4LzENCg0KICAgICAgICAgICAgICAgIHRlcm0gew0KICAgICAgICAgICAg
ICAgICAgICB3aWR0aCA9IDEwMCUNCiAgICAgICAgICAgICAgICAgICAgICBoZWlnaHQgPSAxMDAl
DQogICAgICAgICAgICAgICAgICAgICAgY29sb3IgPSAiY3lhbi9ibHVlOmxpZ2h0LWdyYXkvYmx1
ZSINCiAgICAgICAgICAgICAgICB9DQogICAgICAgICAgfQ0KDQogICAgICAgIHBhbmVsIHsNCiAg
ICAgICAgICAgIHZhbGlnbiA9IGV4dGVuZA0KICAgICAgICAgICAgICBoYWxpZ24gPSBleHRlbmQN
Cg0KICAgICAgICAgICAgICB0b3BfbGVmdCA9ICIsLGN5YW4vYmx1ZSwjMHgyNTBGOiwsbGlnaHQt
Z3JheS9ibHVlLCMweDI1NTQiDQogICAgICAgICAgICAgIHRvcCA9ICIsdGlsaW5nLGN5YW4vYmx1
ZSwjMHgyNTAxOiwsbGlnaHQtZ3JheS9ibHVlLCMweDI1NTAiDQogICAgICAgICAgICAgIHRvcF9y
aWdodCA9ICIsLGN5YW4vYmx1ZSwjMHgyNTEzOiwsbGlnaHQtZ3JheS9ibHVlLCMweDI1NTciDQog
ICAgICAgICAgICAgIGxlZnQgPSAiLHRpbGluZyxjeWFuL2JsdWUsIzB4MjUwMzosLGxpZ2h0LWdy
YXkvYmx1ZSwjMHgyNTUxIg0KICAgICAgICAgICAgICByaWdodCA9ICIsdGlsaW5nLGN5YW4vYmx1
ZSwjMHgyNTAzOiwsbGlnaHQtZ3JheS9ibHVlLCMweDI1NTEiDQogICAgICAgICAgICAgIGJvdHRv
bV9sZWZ0ID0gIiwsY3lhbi9ibHVlLCMweDI1MTc6LCxsaWdodC1ncmF5L2JsdWUsIzB4MjU1QSIN
CiAgICAgICAgICAgICAgYm90dG9tID0gIix0aWxpbmcsY3lhbi9ibHVlLCMweDI1MDE6LCxsaWdo
dC1ncmF5L2JsdWUsIzB4MjU1MCINCiAgICAgICAgICAgICAgYm90dG9tX3JpZ2h0ID0gIix0aWxp
bmcsY3lhbi9ibHVlLCMweDI1MUI6LCxsaWdodC1ncmF5L2JsdWUsIzB4MjU1RCINCg0KICAgICAg
ICAgICAgICBib3JkZXJfd2lkdGggPSAyLzANCiAgICAgICAgICAgICAgYm9yZGVyX2NvbG9yID0g
YnJvd246cmVkDQoNCiAgICAgICAgICAgICAgcGFkZGluZ190b3AgPSA4LzANCiAgICAgICAgICAg
ICAgcGFkZGluZ19ib3R0b20gPSA4LzANCiAgICAgICAgICAgICAgcGFkZGluZ19sZWZ0ID0gOC8x
DQogICAgICAgICAgICAgIHBhZGRpbmdfcmlnaHQgPSA4LzENCg0KICAgICAgICAgICAgICB0ZXJt
IHsNCiAgICAgICAgICAgICAgICAgIHdpZHRoID0gMTAwJQ0KICAgICAgICAgICAgICAgICAgICBo
ZWlnaHQgPSAxMDAlDQogICAgICAgICAgICAgICAgICAgIGZvbnQgPSAiVGltZXMgUmVndWxhciAx
OCINCiAgICAgICAgICAgICAgICAgICAgY29sb3IgPSAiY3lhbi9ibHVlOmxpZ2h0LWdyYXkvYmx1
ZSINCiAgICAgICAgICAgICAgfQ0KICAgICAgICB9DQogICAgfQ0K
--00c09ffb56b88f5f9804755ed0d8--


