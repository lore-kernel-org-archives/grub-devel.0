Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MiAMS-0006ne-8B
	for mharc-grub-devel@gnu.org; Mon, 31 Aug 2009 13:08:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MiAMQ-0006mk-DT
	for grub-devel@gnu.org; Mon, 31 Aug 2009 13:08:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MiAML-0006kd-Tp
	for grub-devel@gnu.org; Mon, 31 Aug 2009 13:08:06 -0400
Received: from [199.232.76.173] (port=37850 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MiAML-0006kY-KS
	for grub-devel@gnu.org; Mon, 31 Aug 2009 13:08:01 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:35181)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MiAMK-0005oU-L1
	for grub-devel@gnu.org; Mon, 31 Aug 2009 13:08:01 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id B74D04C8097
	for <grub-devel@gnu.org>; Mon, 31 Aug 2009 19:07:55 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 9C1324C81E3
	for <grub-devel@gnu.org>; Mon, 31 Aug 2009 19:07:52 +0200 (CEST)
Message-Id: <751BF992-589A-4B57-B877-1E8AF32EBEDB@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980908300756l5c628fabva6c8e515007fee8c@mail.gmail.com>
Content-Type: multipart/signed; boundary=Apple-Mail-1-700848982; micalg=sha1;
	protocol="application/pkcs7-signature"
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Mon, 31 Aug 2009 19:07:52 +0200
References: <894C77D2-2C31-46C5-86B7-4A0590048BFD@zetam.org>
	<11FE1333-A972-45CF-B1CD-6362686774CA@zetam.org>
	<ca0f59980908300756l5c628fabva6c8e515007fee8c@mail.gmail.com>
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [Bug Report] loadenv module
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
X-List-Received-Date: Mon, 31 Aug 2009 17:08:06 -0000


--Apple-Mail-1-700848982
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed;
	delsp=yes
Content-Transfer-Encoding: 7bit

> On Sat, Aug 29, 2009 at 10:03 PM, Yves Blusseau<blusseau@zetam.org>  
> wrote:
>>
>>> Hi,
>>>
>>> i have compiled the current version of grub2 under OSX. I have an  
>>> error
>>> when using the loadenv module:
>>> I don't have any grub.cfg file. When i was at the prompt i do a  
>>> save_env
>>> timeout and grub return me an "out of partition" error.
>>>
>>> I have created a newly grubenv with grub-editenv command before  
>>> the test.
>>>
>>> I have check under qemu and OSX: same error. I was using a GPT  
>>> drive and
>>> the grubenv file is in a hfsplus partition.
>>>
>>> If i set a value with grub-editenv and try to load it from grub  
>>> with the
>>> load_env command, all is working well and the variable is import  
>>> in the
>>> environement.
>>
>> Another usefull information, the problem came from loadenv module  
>> compiled
>> on OSX because if i take only the loadenv.mod compiled on linux  
>> it's work.
>
> This might be caused by some bug in objconv, you could try my github
> repo that uses native converter and see if the problem is still there.

Hi,

if i add TARGET_CC=gcc-4.2 at the configure arguments the problem  
disappear. I check with valgrind and gdb and the prb seems to be in  
the function check_blocklists in commands/loadenv.c

Regards,
Yves

PS: thanks phcoder for the tip
--Apple-Mail-1-700848982
Content-Disposition: attachment;
	filename=smime.p7s
Content-Type: application/pkcs7-signature;
	name=smime.p7s
Content-Transfer-Encoding: base64

MIAGCSqGSIb3DQEHAqCAMIACAQExCzAJBgUrDgMCGgUAMIAGCSqGSIb3DQEHAQAAoIIGSTCCAwIw
ggJroAMCAQICEAMAOQUZKD6tTRh30DfkC/0wDQYJKoZIhvcNAQEFBQAwYjELMAkGA1UEBhMCWkEx
JTAjBgNVBAoTHFRoYXd0ZSBDb25zdWx0aW5nIChQdHkpIEx0ZC4xLDAqBgNVBAMTI1RoYXd0ZSBQ
ZXJzb25hbCBGcmVlbWFpbCBJc3N1aW5nIENBMB4XDTA5MDQxNDEzMzA0NloXDTEwMDQxNDEzMzA0
NlowRDEfMB0GA1UEAxMWVGhhd3RlIEZyZWVtYWlsIE1lbWJlcjEhMB8GCSqGSIb3DQEJARYSYmx1
c3NlYXVAemV0YW0ub3JnMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAnHsh2NH/5qb2
4DH07hhK/dO+to+NYeISv+Bv09Jlwk2yVKfBGjBAsk/o0cGteMjrS+8XuxmhRavOkZRq05eg7jIx
j/goVYk77OAVpHwbrvGF50QZdToe7WosgzKmp0Kj1CRsxRETiCr37Z82EaHi7UriR7lh9sAcjdBL
BK/esI84BITMj1X0hwninr5z+aQJhxxK3LNzV5akLMTCHhjm3zbDfy23FdQd38zlZZF7BX8DLjMo
pYQHrMy0dW9jG3wK56+Y1KerpxFKaaF6Vbe7d3qw1T+L6p+MPLkSo+gMpXR9XsVonYLw+ci/Rye+
b48p1/BLd8dPFj8FzfyS9z4KuQIDAQABo1MwUTAPBgNVHQ8BAf8EBQMDB/mAMBEGCWCGSAGG+EIB
AQQEAwIFoDAdBgNVHREEFjAUgRJibHVzc2VhdUB6ZXRhbS5vcmcwDAYDVR0TAQH/BAIwADANBgkq
hkiG9w0BAQUFAAOBgQA0MvI4LNOjcHDzAEPfF/8lnh92rvTwF1kUFrKSVWRaZRNwGoVqnFf8xVZd
FbzslKj2pJnU1jBxHhnz1HxbmRXU0eUloZktCPfcKy+EMnQa5bvMMH3NaKdoAsj6fabJIqRMRs6k
r/4hnYY6V6U6fhjaz8UMueP4Ru/v6zncwMmfpTCCAz8wggKooAMCAQICAQ0wDQYJKoZIhvcNAQEF
BQAwgdExCzAJBgNVBAYTAlpBMRUwEwYDVQQIEwxXZXN0ZXJuIENhcGUxEjAQBgNVBAcTCUNhcGUg
VG93bjEaMBgGA1UEChMRVGhhd3RlIENvbnN1bHRpbmcxKDAmBgNVBAsTH0NlcnRpZmljYXRpb24g
U2VydmljZXMgRGl2aXNpb24xJDAiBgNVBAMTG1RoYXd0ZSBQZXJzb25hbCBGcmVlbWFpbCBDQTEr
MCkGCSqGSIb3DQEJARYccGVyc29uYWwtZnJlZW1haWxAdGhhd3RlLmNvbTAeFw0wMzA3MTcwMDAw
MDBaFw0xMzA3MTYyMzU5NTlaMGIxCzAJBgNVBAYTAlpBMSUwIwYDVQQKExxUaGF3dGUgQ29uc3Vs
dGluZyAoUHR5KSBMdGQuMSwwKgYDVQQDEyNUaGF3dGUgUGVyc29uYWwgRnJlZW1haWwgSXNzdWlu
ZyBDQTCBnzANBgkqhkiG9w0BAQEFAAOBjQAwgYkCgYEAxKY8VXNV+065yplaHmjAdQRwnd/p/6Me
7L3N9VvyGna9fww6YfK/Uc4B1OVQCjDXAmNaLIkVcI7dyfArhVqqP3FWy688Cwfn8R+RNiQqE88r
1fOCdz0Dviv+uxg+B79AgAJk16emu59l0cUqVIUPSAR/p7bRPGEEQB5kGXJgt/sCAwEAAaOBlDCB
kTASBgNVHRMBAf8ECDAGAQH/AgEAMEMGA1UdHwQ8MDowOKA2oDSGMmh0dHA6Ly9jcmwudGhhd3Rl
LmNvbS9UaGF3dGVQZXJzb25hbEZyZWVtYWlsQ0EuY3JsMAsGA1UdDwQEAwIBBjApBgNVHREEIjAg
pB4wHDEaMBgGA1UEAxMRUHJpdmF0ZUxhYmVsMi0xMzgwDQYJKoZIhvcNAQEFBQADgYEASIzRUIPq
Cy7MDaNmrGcPf6+svsIXoUOWlJ1/TCG4+DYfqi2fNi/A9BxQIJNwPP2t4WFiw9k6GX6EsZkbAMUa
C4J0niVQlGLH2ydxVyWN3amcOY6MIE9lX5Xa9/eH1sYITq726jTlEBpbNU1341YheILcIRk13iSx
0x1G/11fZU8xggMQMIIDDAIBATB2MGIxCzAJBgNVBAYTAlpBMSUwIwYDVQQKExxUaGF3dGUgQ29u
c3VsdGluZyAoUHR5KSBMdGQuMSwwKgYDVQQDEyNUaGF3dGUgUGVyc29uYWwgRnJlZW1haWwgSXNz
dWluZyBDQQIQAwA5BRkoPq1NGHfQN+QL/TAJBgUrDgMCGgUAoIIBbzAYBgkqhkiG9w0BCQMxCwYJ
KoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0wOTA4MzExNzA3NTJaMCMGCSqGSIb3DQEJBDEWBBS5
BnS/pKXZimV59vRHo0VNLhlBUjCBhQYJKwYBBAGCNxAEMXgwdjBiMQswCQYDVQQGEwJaQTElMCMG
A1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRkLjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNv
bmFsIEZyZWVtYWlsIElzc3VpbmcgQ0ECEAMAOQUZKD6tTRh30DfkC/0wgYcGCyqGSIb3DQEJEAIL
MXigdjBiMQswCQYDVQQGEwJaQTElMCMGA1UEChMcVGhhd3RlIENvbnN1bHRpbmcgKFB0eSkgTHRk
LjEsMCoGA1UEAxMjVGhhd3RlIFBlcnNvbmFsIEZyZWVtYWlsIElzc3VpbmcgQ0ECEAMAOQUZKD6t
TRh30DfkC/0wDQYJKoZIhvcNAQEBBQAEggEAlHebrQOiUgYXng1a24KnRa3Mp4EvyGKqrhqy0ax8
1hlh5LphdnZncq8UIeaUBIJyRT/423Z85NX7VaKjtmFyKQXkUUfQo5lNYT7bAX37rhMRwW7zZd69
ViivauO7KDFOrlPjEbDHfgD1YZEvPtRXP160QLFTfC8MKgOwJFBWINi8Tc9mnqT6aX18/Rl/9uu7
jdf3vvXWwyPeBFVWFT9kS9OcbCP8ej9jiyEYQC4GgyDjNoHdPBSTKcyF27Z/hkjfPoI91XMoLipy
rxBewtjITOlUdyYrtWeU7JyBGhZndCnCEDYNuoCmOVjNXh++weHKrLqhxBVvsQtG3npcD5KW9QAA
AAAAAA==

--Apple-Mail-1-700848982--


