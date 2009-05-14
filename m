Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M4iP7-0003WE-5H
	for mharc-grub-devel@gnu.org; Thu, 14 May 2009 17:23:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M4iP5-0003W6-LV
	for grub-devel@gnu.org; Thu, 14 May 2009 17:23:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M4iP4-0003Vu-I6
	for grub-devel@gnu.org; Thu, 14 May 2009 17:23:46 -0400
Received: from [199.232.76.173] (port=58089 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M4iP4-0003Vr-Cw
	for grub-devel@gnu.org; Thu, 14 May 2009 17:23:46 -0400
Received: from mindfields.own-hero.net ([85.214.113.156]:42553)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <decoder@own-hero.net>) id 1M4iP3-0002sa-IO
	for grub-devel@gnu.org; Thu, 14 May 2009 17:23:46 -0400
Received: by mindfields.own-hero.net (Postfix, from userid 500)
	id B064870108; Thu, 14 May 2009 23:23:43 +0200 (CEST)
Received: from [192.168.1.33] (051-211-018-212.ip-addr.teresto.net
	[212.18.211.51])
	by mindfields.own-hero.net (Postfix) with ESMTP id C0D707008B
	for <grub-devel@gnu.org>; Thu, 14 May 2009 23:23:42 +0200 (CEST)
Message-ID: <4A0C8BF3.7090503@own-hero.net>
Date: Thu, 14 May 2009 23:24:03 +0200
From: decoder <decoder@own-hero.net>
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <3497C1B2-D191-48B1-9364-1882648F0C7E@mac.com>
In-Reply-To: <3497C1B2-D191-48B1-9364-1882648F0C7E@mac.com>
X-Enigmail-Version: 0.95.6
Content-Type: multipart/signed; protocol="application/x-pkcs7-signature";
	micalg=sha1; boundary="------------ms070505080209070507020709"
X-Hashcash: 1:22:090514:grub-devel@gnu.org::Q9rsuUn7cANsbwtA:0000000000000000000
	0000000000000000000000000j0i
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Xserve specs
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
X-List-Received-Date: Thu, 14 May 2009 21:23:47 -0000

This is a cryptographically signed message in MIME format.

--------------ms070505080209070507020709
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Hi,


D4T from the thread on the Ubuntu forum reported grub svn revision 2063 
to work with Xserve 1,1 without problems, using fakebios and the proper 
kernel options.

Have a look here for grub config examples that may work: 
http://ubuntuforums.org/showpost.php?p=7082153&postcount=622

The fakebios command seems to be required for this type of machine, and 
the noefi kernel option as well as the video= options are required for 
some kernels, you need to do some experimenting :)


Regards,


Chris


Drew Rosen wrote:
>
> Hi Guys.
>
> Here's our machines... Let us know if you have any more recommendations...
>
> THANK U.
>
>
>>
>> *Hardware Overview:*
>>
>>   Model Name: Xserve
>>   Model Identifier: Xserve1,1
>>   Processor Name: Dual-Core Intel Xeon
>>   Processor Speed: 2.66 GHz
>>   Number Of Processors: 2
>>   Total Number Of Cores: 4
>>   L2 Cache (per processor): 4 MB
>>   Memory: 4 GB
>>   Bus Speed: 1.33 GHz
>>   Boot ROM Version: XS11.0080.B00
>>   SMC Version: 1.11f5
>>   LOM Revision: 1.2.1
>>   Serial Number: G8652097V2Q
> Begin forwarded message:
>
>> *From: * decoder <decoder@own-hero.net <mailto:decoder@own-hero.net>>
>> *Date: * May 14, 2009 2:15:19 PM PDT
>> *To: * The development of GRUB 2 <grub-devel@gnu.org 
>> <mailto:grub-devel@gnu.org>>
>> *Subject: * *Re: latest grub for xserve tests*
>> *Reply-To: * The development of GRUB 2 <grub-devel@gnu.org 
>> <mailto:grub-devel@gnu.org>>
>>
>> decoder wrote:
>>> I've got an Xserve 2,1 to run with grub + a patch that phcoder wrote 
>>> for me. I think it is in the SVN now though :)
>>
>> I have to correct this: as phcoder just told me on IRC, the patch 
>> isn't in SVN yet, but I can provide you the patch: 
>> http://users.own-hero.net/~decoder/xserve21.patch 
>> <http://users.own-hero.net/%7Edecoder/xserve21.patch>
>>
>> Apply it against SVN revision 2194 then it should be working. Use a 
>> grub config as described in the ubuntu thread, if it doesn't work, I 
>> can give you mine as soon as I have access to it again :)
>>
>>
>> Regards,
>>
>>
>> Chris
>>
>>
>>>
>>>
>>>
>>>
>>> Drew Rosen wrote:
>>>> Hi Everybody.
>>>>
>>>> Can someone give a newbie grub person some instructions / links for 
>>>> the latest/best grub to use in an attempt to get a linux OS running 
>>>> well on the Apple Xserve Server MacIntel.
>>>>
>>>> Thanks!
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>> ------------------------------------------------------------------------
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>  
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
> ------------------------------------------------------------------------
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>   


--------------ms070505080209070507020709
Content-Type: application/x-pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

MIAGCSqGSIb3DQEHAqCAMIACAQExCzAJBgUrDgMCGgUAMIAGCSqGSIb3DQEHAQAAoIIJ7TCC
Az8wggKooAMCAQICAQ0wDQYJKoZIhvcNAQEFBQAwgdExCzAJBgNVBAYTAlpBMRUwEwYDVQQI
EwxXZXN0ZXJuIENhcGUxEjAQBgNVBAcTCUNhcGUgVG93bjEaMBgGA1UEChMRVGhhd3RlIENv
bnN1bHRpbmcxKDAmBgNVBAsTH0NlcnRpZmljYXRpb24gU2VydmljZXMgRGl2aXNpb24xJDAi
BgNVBAMTG1RoYXd0ZSBQZXJzb25hbCBGcmVlbWFpbCBDQTErMCkGCSqGSIb3DQEJARYccGVy
c29uYWwtZnJlZW1haWxAdGhhd3RlLmNvbTAeFw0wMzA3MTcwMDAwMDBaFw0xMzA3MTYyMzU5
NTlaMGIxCzAJBgNVBAYTAlpBMSUwIwYDVQQKExxUaGF3dGUgQ29uc3VsdGluZyAoUHR5KSBM
dGQuMSwwKgYDVQQDEyNUaGF3dGUgUGVyc29uYWwgRnJlZW1haWwgSXNzdWluZyBDQTCBnzAN
BgkqhkiG9w0BAQEFAAOBjQAwgYkCgYEAxKY8VXNV+065yplaHmjAdQRwnd/p/6Me7L3N9Vvy
Gna9fww6YfK/Uc4B1OVQCjDXAmNaLIkVcI7dyfArhVqqP3FWy688Cwfn8R+RNiQqE88r1fOC
dz0Dviv+uxg+B79AgAJk16emu59l0cUqVIUPSAR/p7bRPGEEQB5kGXJgt/sCAwEAAaOBlDCB
kTASBgNVHRMBAf8ECDAGAQH/AgEAMEMGA1UdHwQ8MDowOKA2oDSGMmh0dHA6Ly9jcmwudGhh
d3RlLmNvbS9UaGF3dGVQZXJzb25hbEZyZWVtYWlsQ0EuY3JsMAsGA1UdDwQEAwIBBjApBgNV
HREEIjAgpB4wHDEaMBgGA1UEAxMRUHJpdmF0ZUxhYmVsMi0xMzgwDQYJKoZIhvcNAQEFBQAD
gYEASIzRUIPqCy7MDaNmrGcPf6+svsIXoUOWlJ1/TCG4+DYfqi2fNi/A9BxQIJNwPP2t4WFi
w9k6GX6EsZkbAMUaC4J0niVQlGLH2ydxVyWN3amcOY6MIE9lX5Xa9/eH1sYITq726jTlEBpb
NU1341YheILcIRk13iSx0x1G/11fZU8wggNRMIICuqADAgECAhB/+JKnvdBUupK5VoAjDqjF
MA0GCSqGSIb3DQEBBQUAMGIxCzAJBgNVBAYTAlpBMSUwIwYDVQQKExxUaGF3dGUgQ29uc3Vs
dGluZyAoUHR5KSBMdGQuMSwwKgYDVQQDEyNUaGF3dGUgUGVyc29uYWwgRnJlZW1haWwgSXNz
dWluZyBDQTAeFw0wOTAyMTgwOTU1NThaFw0xMDAyMTgwOTU1NThaMIGUMQ8wDQYDVQQEEwZI
b2xsZXIxEjAQBgNVBCoTCUNocmlzdGlhbjEZMBcGA1UEAxMQQ2hyaXN0aWFuIEhvbGxlcjEj
MCEGCSqGSIb3DQEJARYUZGVjb2RlckBvd24taGVyby5uZXQxLTArBgkqhkiG9w0BCQEWHmRl
Y29kZXJAd2pwc2VydmVyLmNzLnVuaS1zYi5kZTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCC
AQoCggEBAOe9eQ89Xghdu02wve0XFE1Ohujht4DOZ0ZvSiCretDkVAl2OQkg8yjBjVzeXmh/
C1emgtL0qOigRct2Fr2jR7JS5XWY3H96uYOwleUQ2YIoHiOgZd8t9x0GKcgBa4KSoxCPSEFS
jOeDRZURiRxV5rn1damNZo1Qgd12tCR/bLotlQ9bRTri/QmFcNoyTZAQbr6DlND5CaKq6f4q
YJHALiS38EootbaK7XMQhixbmBgH14Y9FYjr/WSo3/P5Jj60DJw+4DiE574HlTDmnG5jskik
lOJOTtNUab38Z1ySB2csPtrS6aBXapNoaDB2KXaN+0V31/UGo0N4kzSabMabxJ0CAwEAAaNR
ME8wPwYDVR0RBDgwNoEUZGVjb2RlckBvd24taGVyby5uZXSBHmRlY29kZXJAd2pwc2VydmVy
LmNzLnVuaS1zYi5kZTAMBgNVHRMBAf8EAjAAMA0GCSqGSIb3DQEBBQUAA4GBACkaGj3Ek4Tg
g98haHSvTOLXgLRaQdxH2lmoHatVUDaBHLO90l5MDb34Dt9/fSPQrGvIgAAQirRZZ8ivKriC
0bTfBp9Yo4WZhvTdRkT84ZFM/fQE9BZf27u+KVnwt4cfjpKjw1iSiq1vomITlDFKuFfVk7Pt
fBY2Yqi24tnHGB/wMIIDUTCCArqgAwIBAgIQf/iSp73QVLqSuVaAIw6oxTANBgkqhkiG9w0B
AQUFADBiMQswCQYDVQQGEwJaQTElMCMGA1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkg
THRkLjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNvbmFsIEZyZWVtYWlsIElzc3VpbmcgQ0EwHhcN
MDkwMjE4MDk1NTU4WhcNMTAwMjE4MDk1NTU4WjCBlDEPMA0GA1UEBBMGSG9sbGVyMRIwEAYD
VQQqEwlDaHJpc3RpYW4xGTAXBgNVBAMTEENocmlzdGlhbiBIb2xsZXIxIzAhBgkqhkiG9w0B
CQEWFGRlY29kZXJAb3duLWhlcm8ubmV0MS0wKwYJKoZIhvcNAQkBFh5kZWNvZGVyQHdqcHNl
cnZlci5jcy51bmktc2IuZGUwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQDnvXkP
PV4IXbtNsL3tFxRNTobo4beAzmdGb0ogq3rQ5FQJdjkJIPMowY1c3l5ofwtXpoLS9KjooEXL
dha9o0eyUuV1mNx/ermDsJXlENmCKB4joGXfLfcdBinIAWuCkqMQj0hBUozng0WVEYkcVea5
9XWpjWaNUIHddrQkf2y6LZUPW0U64v0JhXDaMk2QEG6+g5TQ+Qmiqun+KmCRwC4kt/BKKLW2
iu1zEIYsW5gYB9eGPRWI6/1kqN/z+SY+tAycPuA4hOe+B5Uw5pxuY7JIpJTiTk7TVGm9/Gdc
kgdnLD7a0umgV2qTaGgwdil2jftFd9f1BqNDeJM0mmzGm8SdAgMBAAGjUTBPMD8GA1UdEQQ4
MDaBFGRlY29kZXJAb3duLWhlcm8ubmV0gR5kZWNvZGVyQHdqcHNlcnZlci5jcy51bmktc2Iu
ZGUwDAYDVR0TAQH/BAIwADANBgkqhkiG9w0BAQUFAAOBgQApGho9xJOE4IPfIWh0r0zi14C0
WkHcR9pZqB2rVVA2gRyzvdJeTA29+A7ff30j0KxryIAAEIq0WWfIryq4gtG03wafWKOFmYb0
3UZE/OGRTP30BPQWX9u7vilZ8LeHH46So8NYkoqtb6JiE5QxSrhX1ZOz7XwWNmKotuLZxxgf
8DGCA2QwggNgAgEBMHYwYjELMAkGA1UEBhMCWkExJTAjBgNVBAoTHFRoYXd0ZSBDb25zdWx0
aW5nIChQdHkpIEx0ZC4xLDAqBgNVBAMTI1RoYXd0ZSBQZXJzb25hbCBGcmVlbWFpbCBJc3N1
aW5nIENBAhB/+JKnvdBUupK5VoAjDqjFMAkGBSsOAwIaBQCgggHDMBgGCSqGSIb3DQEJAzEL
BgkqhkiG9w0BBwEwHAYJKoZIhvcNAQkFMQ8XDTA5MDUxNDIxMjQwM1owIwYJKoZIhvcNAQkE
MRYEFNjDkfmJXeKED/PCdpDxORTzftDOMFIGCSqGSIb3DQEJDzFFMEMwCgYIKoZIhvcNAwcw
DgYIKoZIhvcNAwICAgCAMA0GCCqGSIb3DQMCAgFAMAcGBSsOAwIHMA0GCCqGSIb3DQMCAgEo
MIGFBgkrBgEEAYI3EAQxeDB2MGIxCzAJBgNVBAYTAlpBMSUwIwYDVQQKExxUaGF3dGUgQ29u
c3VsdGluZyAoUHR5KSBMdGQuMSwwKgYDVQQDEyNUaGF3dGUgUGVyc29uYWwgRnJlZW1haWwg
SXNzdWluZyBDQQIQf/iSp73QVLqSuVaAIw6oxTCBhwYLKoZIhvcNAQkQAgsxeKB2MGIxCzAJ
BgNVBAYTAlpBMSUwIwYDVQQKExxUaGF3dGUgQ29uc3VsdGluZyAoUHR5KSBMdGQuMSwwKgYD
VQQDEyNUaGF3dGUgUGVyc29uYWwgRnJlZW1haWwgSXNzdWluZyBDQQIQf/iSp73QVLqSuVaA
Iw6oxTANBgkqhkiG9w0BAQEFAASCAQBJHaHB0g3W9JtOWBVKzhlczgzIcNYhbT+UE0X5MGHN
louz7BWDo1mvYq+SyscVzBdINMbXvxhmBzWuX573DHAH8On30wwEuJ35f73G7/b3OqtqAHsJ
7SMJfrk/FX5HVuvYtyzPAdzDFkgKRey3+802svxlVVjWVkHiDrU0sHX0c+5qFij15w6pLIqB
qD/poTkWDJ5PVweYJuzosGSPhjRqobQ6pCuiCufo1wCe1FAxQo3CmXZFlXsaslsUn6LD98up
AXHU0x9U06R3QZtBsPNQcInWWn3yPBF7yRP2ahWMxqY7FJdJblarPp4WF2pGrh2ypX+bxbKY
nkJlL9cP64NxAAAAAAAA
--------------ms070505080209070507020709--


